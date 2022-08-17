From: "jappeace" <jappeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/keter: init at 2.0.1
Date: Wed, 17 Aug 2022 10:18:52 +0000
Message-ID: <162484.rc947748615@nixpkgs.nixlore.dev>
In-Reply-To: <162484.rc936720436@nixpkgs.nixlore.dev>
References: <162484@nixpkgs.nixlore.dev> <162484.rc936720436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162484#discussion_r947748615
X-GitHub-Login: jappeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/keter/default.nix b/nixos/modules/services/web-servers/keter/default.nix
> @@ -0,0 +1,163 @@
> [...]
> +
> +      secretScript = lib.mkOption {
> +        type = lib.types.str;
> +        default = "";
> +        description = ''
> +          Allows loading of private environment variables,
> +          ```
> +          ```

Likely cut and pasted into the example, I deleted this.
