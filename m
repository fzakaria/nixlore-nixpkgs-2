From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.streetsidesoftware.code-spell-checker: Init at 1.10.2
Date: Sat, 16 Jan 2021 16:01:26 +0000
Message-ID: <109533.rc558940938@nixpkgs.nixlore.dev>
In-Reply-To: <109533.patch.b26575bcd288@nixpkgs.nixlore.dev>
References: <109533@nixpkgs.nixlore.dev> <109533.patch.b26575bcd288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109533#discussion_r558940938
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/vscode-extensions/default.nix b/pkgs/misc/vscode-extensions/default.nix
> @@ -503,6 +503,18 @@ let
> [...]
> +        mktplcRef = {
> +          name = "code-spell-checker";
> +          publisher = "streetsidesoftware";
> +          version = "1.10.2";
> +          sha256 = "sha256-K8pcjjy9cPEvjsz3avFf4pmifJm4L0uSOMy34rIhgNI=";
> +        };
> +        meta = {
> +          license = stdenv.lib.licenses.mit;

```suggestion
          license = lib.licenses.mit;
```
For new packages or updates using stdenv.lib is no longer allowed per contributing guide.
