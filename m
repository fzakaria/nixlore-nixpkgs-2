From: "Lord-Valen" <Lord-Valen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pihole: init at various
Date: Wed, 13 Sep 2023 03:42:53 +0000
Message-ID: <224881.rc1323893548@nixpkgs.nixlore.dev>
In-Reply-To: <224881@nixpkgs.nixlore.dev>
References: <224881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224881#discussion_r1323893548
X-GitHub-Login: Lord-Valen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/pihole-adminlte/default.nix b/pkgs/servers/pihole-adminlte/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  pname = "pihole-adminlte";
> +  version = "5.20.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "pi-hole";
> +    repo = "AdminLTE";
> +    rev = "v${version}";
> +    sha256 = "sha256-ubGVP4BQNrGPXU8WGkX2rQktWmTGCTof//2yjykolIM=";

```suggestion
    hash = "sha256-ubGVP4BQNrGPXU8WGkX2rQktWmTGCTof//2yjykolIM=";
```
