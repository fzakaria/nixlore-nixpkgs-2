From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kakoune.cr: init at unstable-2021-04-30
Date: Fri, 07 May 2021 22:27:02 +0000
Message-ID: <115011.rc628577211@nixpkgs.nixlore.dev>
In-Reply-To: <115011.patch.72845576fa87@nixpkgs.nixlore.dev>
References: <115011@nixpkgs.nixlore.dev> <115011.patch.72845576fa87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115011#discussion_r628577211
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/kakoune.cr/default.nix b/pkgs/applications/editors/kakoune.cr/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +
> +  dependencies = [ bat fd fzf jq ];
> +
> +  src = fetchFromGitHub {
> +    repo = "kakoune.cr";
> +    owner = "alexherbo2";
> +    rev = "48d2875c743c9180e40e372ed06a3abd21a4683a";
> +    sha256 = "0l34cw6vzd87ivm7b7n8ry3mivi50pgjkklpapv766zgdpr2snip";

```suggestion
    rev = "c0bfd9e76a972359098af9f1957ab681e3a54318";
    sha256 = "sha256-acqC5RT9duI/zmE5Nk7COI2sQzvi0lkmLJ8orvBOL7c=";
```
Updated while I was at it.
