From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.nocturne: init at unstable-2022-10-15
Date: Sun, 08 Jan 2023 23:24:01 +0000
Message-ID: <208847.c1374957977@nixpkgs.nixlore.dev>
In-Reply-To: <208847@nixpkgs.nixlore.dev>
References: <208847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208847#issuecomment-1374957977
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Makes sense.

On Sunday, 8 January 2023, Samuel Ainsworth ***@***.***>
wrote:

> ***@***.**** commented on this pull request.
> ------------------------------
>
> In pkgs/development/python-modules/nocturne/default.nix
> <https://github.com/NixOS/nixpkgs/pull/208847#discussion_r1064196403>:
>
> > +, cmake
> +, fetchFromGitHub
> +, gtest
> +, hydra-core
> +, lib
> +, nlohmann_json
> +, pybind11
> +, PyVirtualDisplay
> +, sfml
> +, substituteAll
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "nocturne";
> +  version = "unstable-2022-10-15";
> +  format = "setuptools";
>
> AFAICT nocturne does not specify a minimum python version, so I'd like to
> keep this unspecified for now. We can always add a disabled = pythonOlder
> "..." if version issues come up in the future
>
> —
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/208847#discussion_r1064196403>, or
> unsubscribe
> <https://github.com/notifications/unsubscribe-auth/AABICNFYEGNWZR734ZPZVMLWRMODLANCNFSM6AAAAAATPLCIQM>
> .
> You are receiving this because you were mentioned.Message ID:
> ***@***.***>
>
