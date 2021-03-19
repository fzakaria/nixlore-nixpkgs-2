From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eddie-ui: init at 2.20.0
Date: Fri, 19 Mar 2021 18:57:28 +0000
Message-ID: <105195.rc597910245@nixpkgs.nixlore.dev>
In-Reply-To: <105195.patch.cce47ea218bf@nixpkgs.nixlore.dev>
References: <105195@nixpkgs.nixlore.dev> <105195.patch.cce47ea218bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105195#discussion_r597910245
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/eddie-ui/default.nix b/pkgs/applications/networking/eddie-ui/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "AirVPN";
> +    repo = "Eddie";
> +    rev = version;
> +    sha256 = "0wack2xc5vk2b5i6knhqqcppdc3cml1swys3kprdpazrcim79yvg";
> +  };
> +
> +  buildInputs = [openvpn mono stunnel];

```suggestion
  buildInputs = [ openvpn mono stunnel ];
```
