From: "JJJollyjim" <JJJollyjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pleroma-otp: init at 2.2.2
Date: Wed, 18 Nov 2020 02:56:17 +0000
Message-ID: <103138.rc525689688@nixpkgs.nixlore.dev>
In-Reply-To: <103138.patch.231c5a576a95@nixpkgs.nixlore.dev>
References: <103138@nixpkgs.nixlore.dev> <103138.patch.231c5a576a95@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103138#discussion_r525689688
X-GitHub-Login: JJJollyjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/pleroma.nix b/nixos/modules/services/networking/pleroma.nix
> @@ -0,0 +1,137 @@
> [...]
> +
> +      configs = mkOption {
> +        type = with types; listOf str;
> +        description = ''
> +          Pleroma public configuration.
> +
> +          This list gets appended from left to
> +          write into /etc/pleroma/config.exs. Elixir evaluates its

`write` should be `right` here :)
