From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages: Add pyocclient and dash bootstrap components
Date: Tue, 11 Jul 2023 21:10:47 +0000
Message-ID: <177038.rc1260286528@nixpkgs.nixlore.dev>
In-Reply-To: <177038.patch.83ba1101126e@nixpkgs.nixlore.dev>
References: <177038@nixpkgs.nixlore.dev> <177038.patch.83ba1101126e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177038#discussion_r1260286528
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/dash-bootstrap-components/default.nix b/pkgs/development/python-modules/dash-bootstrap-components/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  meta = with lib; {
> +    description = "Library of Bootstrap components for use with Plotly Dash";
> +    longDescription = ''
> +      dash-bootstrap-components is a library of Bootstrap components for use with Plotly Dash,
> +      that makes it easier to build consistently styled Dash apps with complex, responsive layouts.
> +    '';
> +    homepage = "https://github.com/facultyai/dash-bootstrap-components";
> +    changelog = "https://raw.githubusercontent.com/owncloud/pyocclient/master/docs/source/CHANGES.rst";

```suggestion
    changelog = "https://github.com/facultyai/dash-bootstrap-components/blob/r${version}/docs/content/changelog.md";
```
