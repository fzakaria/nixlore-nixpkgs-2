From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lynx: add patch for CVE-2021-38165
Date: Sat, 07 Aug 2021 22:37:33 +0000
Message-ID: <133057.rc684685423@nixpkgs.nixlore.dev>
In-Reply-To: <133057.patch.ddce0ec126f1@nixpkgs.nixlore.dev>
References: <133057@nixpkgs.nixlore.dev> <133057.patch.ddce0ec126f1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133057#discussion_r684685423
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/lynx/default.nix b/pkgs/applications/networking/browsers/lynx/default.nix
> @@ -22,6 +23,14 @@ stdenv.mkDerivation rec {
>  
>    hardeningEnable = [ "pie" ];
>  
> +  patches = [

```suggestion
  patches = [
```
