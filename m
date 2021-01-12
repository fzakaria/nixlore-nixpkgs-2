From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chisel: init at 1.7.3
Date: Tue, 12 Jan 2021 01:53:23 +0000
Message-ID: <108931.rc555459982@nixpkgs.nixlore.dev>
In-Reply-To: <108931.rc554787705@nixpkgs.nixlore.dev>
References: <108931@nixpkgs.nixlore.dev> <108931.rc554787705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108931#discussion_r555459982
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/chisel/default.nix b/pkgs/tools/networking/chisel/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +      Chisel is a fast TCP/UDP tunnel, transported over HTTP, secured via
> +      SSH. Single executable including both client and server. Chisel is
> +      mainly useful for passing through firewalls, though it can also be
> +      used to provide a secure endpoint into your network.
> +    '';
> +    homepage = "https://github.com/jpillora/chisel";
> +    license = with licenses; [ mit ];
> +    maintainers = with maintainers; [ fab ];

If platforms is unix then it can be omitted since that's what it's set to by buildGoModule.
