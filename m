From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tym: init at 3.3.0
Date: Fri, 16 Sep 2022 09:27:50 +0000
Message-ID: <176276.rc972831144@nixpkgs.nixlore.dev>
In-Reply-To: <176276.patch.08e983e720d6@nixpkgs.nixlore.dev>
References: <176276@nixpkgs.nixlore.dev> <176276.patch.08e983e720d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176276#discussion_r972831144
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/tym/default.nix b/pkgs/applications/terminal-emulators/tym/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "tym";
> +  version = "3.3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "endaaman";
> +    repo = "${pname}";
> +    rev = "${version}";

```suggestion
    repo = "tym";
    rev = version;
```
