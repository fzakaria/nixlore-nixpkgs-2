From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python Package set updates
Date: Sun, 29 Aug 2021 17:57:49 +0000
Message-ID: <135832.rc698049688@nixpkgs.nixlore.dev>
In-Reply-To: <135832.rc698047493@nixpkgs.nixlore.dev>
References: <135832@nixpkgs.nixlore.dev> <135832.rc698047493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135832#discussion_r698049688
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ipykernel/tests.nix b/pkgs/development/python-modules/ipykernel/tests.nix
> @@ -0,0 +1,57 @@
> [...]
> +  dontInstall = true;
> +
> +  checkInputs = [
> +    flaky
> +    ipykernel
> +    ipyparallel
> +    nose
> +    pytestCheckHook

I don't understand what you are saying.

Does the test suite need both pytest and nose? Yes.
