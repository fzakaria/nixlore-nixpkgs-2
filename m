From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security.gnupg: provisioning GnuPG-protected secrets through the Nix store
Date: Wed, 09 Dec 2020 21:58:14 +0000
Message-ID: <93659.rc539679103@nixpkgs.nixlore.dev>
In-Reply-To: <93659.patch.b20d50047f44@nixpkgs.nixlore.dev>
References: <93659@nixpkgs.nixlore.dev> <93659.patch.b20d50047f44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93659#discussion_r539679103
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/gnupg.nix b/nixos/modules/security/gnupg.nix
> @@ -0,0 +1,270 @@
> [...]
> +    description = ''
> +      Default base path for the <literal>gpg</literal> option
> +      of the <link linkend="opt-security.gnupg.secrets">secrets</link>.
> +      Note that you may set it up with something like:
> +      <literal>builtins.getEnv "PASSWORD_STORE_DIR" + "/machines/example"</literal>.
> +    '';
> +  };
> +  secrets = lib.mkOption {

I typically find it improves readability and navigability if there is an empty line between option definitions.
