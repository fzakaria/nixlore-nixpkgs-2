From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openfortigui: init at 0.9.8-1
Date: Wed, 23 Oct 2024 07:08:52 +0000
Message-ID: <214308.rc1812019630@nixpkgs.nixlore.dev>
In-Reply-To: <214308.patch.aa8bfd15064d@nixpkgs.nixlore.dev>
References: <214308@nixpkgs.nixlore.dev> <214308.patch.aa8bfd15064d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214308#discussion_r1812019630
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/openfortigui/default.nix b/pkgs/applications/networking/openfortigui/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +, lib
> +, git
> +, libsForQt5
> +, fetchgit
> +}:
> +
> +stdenv.mkDerivation rec {
> +    pname = "openfortigui";

```suggestion
  pname = "openfortigui";
```
Please use two spaces for indentation
