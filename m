From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pleroma: wrap pleroma_ctl with RELEASE_COOKIE
Date: Sun, 20 Mar 2022 11:43:24 +0000
Message-ID: <164398.c1073233001@nixpkgs.nixlore.dev>
In-Reply-To: <164398@nixpkgs.nixlore.dev>
References: <164398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/164398#issuecomment-1073233001
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, everyone who has set `pleroma.package` to something has to add a `.override { cookieFile = "/var/lib/pleroma/.cookie"; }` now. I don't really like that this breaks existing setups without any warning.
