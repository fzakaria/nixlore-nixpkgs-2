From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quich: init at 3.1.0
Date: Thu, 01 Apr 2021 22:29:48 +0000
Message-ID: <118286.rc605980163@nixpkgs.nixlore.dev>
In-Reply-To: <118286.patch.0d5bb58c52d4@nixpkgs.nixlore.dev>
References: <118286@nixpkgs.nixlore.dev> <118286.patch.0d5bb58c52d4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118286#discussion_r605980163
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/quich/default.nix b/pkgs/tools/misc/quich/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "quich"; 
> +  version = "3.1.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "Usbac";
> +    repo = pname;

```suggestion
    repo = pname;
```
