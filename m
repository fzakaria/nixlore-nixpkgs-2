From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python Package set updates
Date: Sun, 29 Aug 2021 17:37:30 +0000
Message-ID: <135832.rc698047493@nixpkgs.nixlore.dev>
In-Reply-To: <135832@nixpkgs.nixlore.dev>
References: <135832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135832#discussion_r698047493
X-GitHub-Login: SuperSandro2000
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

You are sure the tests get upstream not executed by nose?
