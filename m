From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sonobus: init at 1.6.2
Date: Wed, 18 Jan 2023 09:31:13 +0000
Message-ID: <211341.rc1073293959@nixpkgs.nixlore.dev>
In-Reply-To: <211341.patch.57221929c932@nixpkgs.nixlore.dev>
References: <211341@nixpkgs.nixlore.dev> <211341.patch.57221929c932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211341#discussion_r1073293959
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/sonobus/default.nix b/pkgs/applications/audio/sonobus/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "sonobus";
> +  version = "1.6.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "sonosaurus";
> +    repo = pname;
> +    rev = "${version}";

```suggestion
    repo = "sonobus";
    rev = version;
```
