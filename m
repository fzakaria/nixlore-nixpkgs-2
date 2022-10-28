From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.telegraph: 2.1.0 -> 2.2.0
Date: Fri, 28 Oct 2022 14:48:53 +0000
Message-ID: <197990.rc1008151779@nixpkgs.nixlore.dev>
In-Reply-To: <197990.patch.bc7ebd095e4f@nixpkgs.nixlore.dev>
References: <197990@nixpkgs.nixlore.dev> <197990.patch.bc7ebd095e4f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197990#discussion_r1008151779
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/telegraph/default.nix b/pkgs/development/python-modules/telegraph/default.nix
> @@ -9,14 +9,14 @@
> [...]
>    disabled = pythonOlder "3.6";
>  
>    src = fetchFromGitHub {
>      repo = "telegraph";
>      owner = "python273";
> -    sha256 = "ChlQJu4kHkXUf4gOtW5HS+ThP3eQL7LsyANeS/10pLo=";
> -    rev = "da629de7c00c3b8b0c7ab8ef4bf23caf419a3c6c";
> +    sha256 = "xARX8lSOftNVYY4InR5vU4OiguCJJJZv/W76G9eLgNY=";

How did you arrive at this unusual hash formatting?
