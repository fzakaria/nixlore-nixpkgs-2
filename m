From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.fuzzyfinder: init at 2.1.0, caerbannog: init at 0.3
Date: Tue, 23 Feb 2021 08:40:54 +0000
Message-ID: <114039.rc580852502@nixpkgs.nixlore.dev>
In-Reply-To: <114039.patch.38a06682961d@nixpkgs.nixlore.dev>
References: <114039@nixpkgs.nixlore.dev> <114039.patch.38a06682961d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114039#discussion_r580852502
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/caerbannog/default.nix b/pkgs/applications/misc/caerbannog/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  pname = "caerbannog";
> +  version = "0.3";
> +
> +  format = "other";
> +
> +  src = fetchgit {
> +    url = "https://git.sr.ht/~craftyguy/caerbannog";
> +    rev = "0.3";

```suggestion
    rev = version;
```
