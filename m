From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cerebral-debugger: init at 3.1.0
Date: Tue, 24 Nov 2020 23:00:05 +0000
Message-ID: <103027.rc529975272@nixpkgs.nixlore.dev>
In-Reply-To: <103027.patch.4e2edcd72800@nixpkgs.nixlore.dev>
References: <103027@nixpkgs.nixlore.dev> <103027.patch.4e2edcd72800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103027#discussion_r529975272
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/cerebral-debugger/default.nix b/pkgs/development/cerebral-debugger/default.nix
> @@ -0,0 +1,54 @@
> +{ stdenv
> +, fetchurl
> +, makeWrapper
> +, electron_4
> +}:
> +stdenv.mkDerivation rec {
> +

```suggestion
}:

stdenv.mkDerivation rec {
```
