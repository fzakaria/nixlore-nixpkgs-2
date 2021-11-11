From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netdiscover: init at 0.8.1
Date: Thu, 11 Nov 2021 14:32:23 +0000
Message-ID: <145184.rc747548247@nixpkgs.nixlore.dev>
In-Reply-To: <145184.patch.4aea8b21ed87@nixpkgs.nixlore.dev>
References: <145184@nixpkgs.nixlore.dev> <145184.patch.4aea8b21ed87@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145184#discussion_r747548247
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/netdiscover/default.nix b/pkgs/tools/networking/netdiscover/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "netdiscover";
> +  version = "0.8.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "netdiscover-scanner";
> +    repo = pname;
> +    rev = "${version}";

```suggestion
    rev = version;
```
