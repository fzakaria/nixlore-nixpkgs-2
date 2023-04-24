From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost182: init at 1.82.0
Date: Mon, 24 Apr 2023 20:14:07 +0000
Message-ID: <227057.rc1175739515@nixpkgs.nixlore.dev>
In-Reply-To: <227057.patch.e73da62a1d41@nixpkgs.nixlore.dev>
References: <227057@nixpkgs.nixlore.dev> <227057.patch.e73da62a1d41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227057#discussion_r1175739515
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/boost-build/default.nix b/pkgs/development/tools/boost-build/default.nix
> @@ -39,6 +39,8 @@ stdenv.mkDerivation {
>    postPatch = ''

@wegank What are your thoughts on this?

```suggestion
  postPatch = lib.optionalString stdenv.isDarwin ''
```
