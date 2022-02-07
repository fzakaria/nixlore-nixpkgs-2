From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd: Implement reload triggers
Date: Mon, 07 Feb 2022 16:36:02 +0000
Message-ID: <157329.rc800842410@nixpkgs.nixlore.dev>
In-Reply-To: <157329.patch.8d925cc8db5f@nixpkgs.nixlore.dev>
References: <157329@nixpkgs.nixlore.dev> <157329.patch.8d925cc8db5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157329#discussion_r800842410
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/activation-script.section.md b/nixos/doc/manual/development/activation-script.section.md
> @@ -0,0 +1,68 @@
> [...]
> +snippets accordingly. As a simple example:
> +
> +```nix
> +system.activationScripts.my-activation-script = {
> +  deps = [ "etc" ];
> +  # supportsDryActivation = true;
> +  text = ''
> +    echo "Hallo i bims"

:eyes:
