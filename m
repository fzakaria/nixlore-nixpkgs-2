From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: create missing static gzip and brotli files
Date: Tue, 23 Aug 2022 10:00:42 +0000
Message-ID: <187936.c1223843883@nixpkgs.nixlore.dev>
In-Reply-To: <187936@nixpkgs.nixlore.dev>
References: <187936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187936#issuecomment-1223843883
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.

Do I understand it right that upstream https://github.com/mastodon/mastodon/pull/19025 and this PR are mutually exclusive? If yes I'd rather wait for wether upstream's PR gets merged or not before reviewing this one.

Also I think if either of the two would get merged, we'd need the appropriate nginx config. Could you add that to the module?
