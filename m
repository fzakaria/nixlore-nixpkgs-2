From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mautrix-discord: init at unstable-2022-11-04
Date: Thu, 10 Nov 2022 23:28:48 +0000
Message-ID: <200462.rc1019701092@nixpkgs.nixlore.dev>
In-Reply-To: <200462.patch.8b79b5539ffa@nixpkgs.nixlore.dev>
References: <200462@nixpkgs.nixlore.dev> <200462.patch.8b79b5539ffa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200462#discussion_r1019701092
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mautrix-discord/default.nix b/pkgs/servers/mautrix-discord/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  pname = "mautrix-discord";
> +  version = "unstable-2022-11-04";
> +
> +  src = fetchFromGitHub {
> +    owner = "mautrix";
> +    repo = "discord";
> +    rev = "f53975cc91e3c643a722adf0d3e0dfb98d0127a2";
> +    sha256 = "sha256-xUALcN5oQfwC6gmOeygCkOAXJrJzNitBxHRFAKKgFvE=";

```suggestion
    hash = "sha256-xUALcN5oQfwC6gmOeygCkOAXJrJzNitBxHRFAKKgFvE=";
```
