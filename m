From: "bbjubjub2494" <bbjubjub2494@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] base16-universal-manager: init at 1.0
Date: Fri, 07 May 2021 14:21:32 +0000
Message-ID: <121995.rc628249351@nixpkgs.nixlore.dev>
In-Reply-To: <121995.patch.dab5fdee8171@nixpkgs.nixlore.dev>
References: <121995@nixpkgs.nixlore.dev> <121995.patch.dab5fdee8171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121995#discussion_r628249351
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/base16-universal-manager/default.nix b/pkgs/applications/misc/base16-universal-manager/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +	};
> +  vendorSha256 = "19rba689319w3wf0b10yafydyz01kqg8b051vnijcyjyk0khwvsk";
> +  meta = with lib; {
> +    description = "A universal manager to set base16 themes for any supported application";
> +    homepage = "https://github.com/pinpox/base16-universal-manager";
> +    license = licenses.mit;
> +    maintainers = [ "Joakim Holm <joakimholm@protonmail.com>" ];
> +    platforms = platforms.linux ++ platforms.darwin;

would `platform.unix` or `platforms.all` make sense?
