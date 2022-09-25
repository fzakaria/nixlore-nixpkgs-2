From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ansible-lint: 6.5.2 -> 6.7.0
Date: Sun, 25 Sep 2022 21:05:24 +0000
Message-ID: <192919.rc979461162@nixpkgs.nixlore.dev>
In-Reply-To: <192919.patch.0ea523cb3f0f@nixpkgs.nixlore.dev>
References: <192919@nixpkgs.nixlore.dev> <192919.patch.0ea523cb3f0f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192919#discussion_r979461162
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ansible-lint/default.nix b/pkgs/development/python-modules/ansible-lint/default.nix
> @@ -42,7 +44,9 @@ buildPythonPackage rec {
>    propagatedBuildInputs = [
>      ansible-compat
>      ansible-core
> +    black

Is not black a runtime dependency, too?!
