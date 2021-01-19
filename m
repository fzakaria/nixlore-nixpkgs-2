From: "AkihiroSuda" <AkihiroSuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdctl: 0.4.0 -> 0.5.0
Date: Tue, 19 Jan 2021 23:52:28 +0000
Message-ID: <109938.c763218733@nixpkgs.nixlore.dev>
In-Reply-To: <109938@nixpkgs.nixlore.dev>
References: <109938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109938#issuecomment-763218733
X-GitHub-Login: AkihiroSuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, when `isolation` is missing, it's simply ignored with a warning message. No need to specify --net.
