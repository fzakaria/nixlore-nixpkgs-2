From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackagesExtensions: override all Python package sets at once
Date: Thu, 02 Jul 2020 12:08:58 +0000
Message-ID: <91850.rc448954477@nixpkgs.nixlore.dev>
In-Reply-To: <91850.rc447983936@nixpkgs.nixlore.dev>
References: <91850@nixpkgs.nixlore.dev> <91850.rc447983936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91850#discussion_r448954477
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -9720,6 +9720,10 @@ in
>    pythonInterpreters = callPackage ./../development/interpreters/python {};
>    inherit (pythonInterpreters) python27 python35 python36 python37 python38 python39 python3Minimal pypy27 pypy36;
>  
> +  # Overrides applied to all Python package sets
> +  pythonPackagesOverrides = [
> +    (self: super: { })

Correct. I added this here to show what kind of "type" is needed.
