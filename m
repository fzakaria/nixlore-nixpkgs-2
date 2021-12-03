From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.gmplot: Init at 1.4.1
Date: Fri, 03 Dec 2021 04:35:03 +0000
Message-ID: <148373.rc761640598@nixpkgs.nixlore.dev>
In-Reply-To: <148373.patch.d2d21a1a4bcc@nixpkgs.nixlore.dev>
References: <148373@nixpkgs.nixlore.dev> <148373.patch.d2d21a1a4bcc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148373#discussion_r761640598
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gmplot/default.nix b/pkgs/development/python-modules/gmplot/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    rev = "80b421bd68faf43ec58549beefc817c7425ef80c";
> +    sha256 = "sha256-GSeXVvc0b8eH+qTJp1/3UhWAQL3Cdbqs3Y3lI7PdvXQ=";
> +  };
> +
> +  propagatedBuildInputs = [ requests ];
> +
> +  meta = with lib; {
> +    description = "A matplotlib-like interface to render all the data you'd like on top of Google Maps.";

```suggestion
    description = "A matplotlib-like interface to render all the data you'd like on top of Google Maps";
```
https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#submitting-changes
