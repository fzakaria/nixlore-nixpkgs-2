From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boundary: 0.2.1 -> 0.2.2
Date: Thu, 20 May 2021 11:01:09 +0000
Message-ID: <123781.rc635997134@nixpkgs.nixlore.dev>
In-Reply-To: <123781.rc635974320@nixpkgs.nixlore.dev>
References: <123781@nixpkgs.nixlore.dev> <123781.rc635974320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123781#discussion_r635997134
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/boundary/default.nix b/pkgs/tools/networking/boundary/default.nix
> @@ -18,9 +18,9 @@ stdenv.mkDerivation rec {
>        };
>      in
>      fetchsrc version {

Sure, why not :)
How about `selectSystem`?
"select" is the technical term for `.` in Nix. https://nixos.org/manual/nix/stable/#table-operators
