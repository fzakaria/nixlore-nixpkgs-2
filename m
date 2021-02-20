From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: remove unused imports, fix suggestions
Date: Sat, 20 Feb 2021 15:36:53 +0000
Message-ID: <113764.rc579671613@nixpkgs.nixlore.dev>
In-Reply-To: <113764.rc579643071@nixpkgs.nixlore.dev>
References: <113764@nixpkgs.nixlore.dev> <113764.rc579643071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113764#discussion_r579671613
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/netdata/default.nix b/pkgs/tools/system/netdata/default.nix
> @@ -36,6 +36,8 @@ in stdenv.mkDerivation rec {
>      ++ optionals withSsl [ openssl.dev ];

Honestly can't think of a good reason why you'd ever build this without SSL, but I'm going to leave that for a future PR
