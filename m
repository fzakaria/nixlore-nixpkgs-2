From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stylua: 0.14.3 -> 0.15.0
Date: Thu, 22 Sep 2022 01:12:48 +0000
Message-ID: <192279.c1254386879@nixpkgs.nixlore.dev>
In-Reply-To: <192279@nixpkgs.nixlore.dev>
References: <192279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192279#issuecomment-1254386879
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > error: Package `stylua v0.15.0 (/build/source)` does not have the feature `all-features`
> 
> in ci it is taken as a flag (`--all-features`) and `--features all-features` doesn't work

Set buildflags/checkflags to use `--all-features` if features is unset?
