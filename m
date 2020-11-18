From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mitmproxy: 5.2 -> 5.3.0
Date: Wed, 18 Nov 2020 00:27:25 +0000
Message-ID: <104110.rc525614669@nixpkgs.nixlore.dev>
In-Reply-To: <104110.patch.fbf5035a7925@nixpkgs.nixlore.dev>
References: <104110@nixpkgs.nixlore.dev> <104110.patch.fbf5035a7925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104110#discussion_r525614669
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mitmproxy/default.nix b/pkgs/development/python-modules/mitmproxy/default.nix
> @@ -37,32 +37,28 @@
> [...]
>    patches = [
> -    # Apply patch from upstream to make mitmproxy v5.2 compatible with urwid >v2.1.0
> -    (fetchpatch {
> -      name = "urwid-lt-2.1.0.patch";
> -      url = "https://github.com/mitmproxy/mitmproxy/commit/ea9177217208fdf642ffc54f6b1f6507a199350c.patch";
> -      sha256 = "1z5r8izg5nvay01ywl3xc6in1vjfi9f144j057p3k5rzfliv49gg";
> -    })
>    ];

do you mind removing the entire patches attr
