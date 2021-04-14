From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inotify-tools: 3.20.2.2 -> 3.20.11.0
Date: Wed, 14 Apr 2021 19:09:57 +0000
Message-ID: <119450.rc613519348@nixpkgs.nixlore.dev>
In-Reply-To: <119450.patch.6649c6d75c8a@nixpkgs.nixlore.dev>
References: <119450@nixpkgs.nixlore.dev> <119450.patch.6649c6d75c8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119450#discussion_r613519348
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/inotify-tools/default.nix b/pkgs/development/tools/misc/inotify-tools/default.nix
> @@ -2,22 +2,15 @@
> [...]
>      owner = "rvoicilas";
>      rev = version;
> -    sha256 = "1r12bglkb0bkqff6kgxjm81hk6z20nrxq3m7iv15d4nrqf9pm7s0";
> +    sha256 = "1m8avqccrhm38krlhp88a7v949f3hrzx060bbrr5dp5qw2nmw9j2";
>    };
>  
> -  patches = [
> -    (fetchpatch {

Please remove fetchpatch from inputs.
