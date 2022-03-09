From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wails: init at 2.0.0-beta.33
Date: Wed, 09 Mar 2022 15:01:03 +0000
Message-ID: <162947.rc822741734@nixpkgs.nixlore.dev>
In-Reply-To: <162947.rc822207945@nixpkgs.nixlore.dev>
References: <162947@nixpkgs.nixlore.dev> <162947.rc822207945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162947#discussion_r822741734
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/wails/default.nix b/pkgs/development/tools/wails/default.nix
> @@ -0,0 +1,91 @@
> [...]
> +    {
> +      owner = "wailsapp";
> +      repo = pname;
> +      rev = "v${version}";
> +      sha256 = "efxOL/FllToum0P4JyAJt0fbrznTFYh7czTWpZu3uk0=";
> +    } + "/v2";
> +
> +  vendorSha256 = "qPMVsvud2L7hpXUOfYYMiO32JXff8ZZC34EsxFoSJ0g=";

Yeah, usually only `sha256:` is stripped. Later `sha256` could be renamed to `hash` and everything can continue to work.
