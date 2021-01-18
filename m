From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Mon, 18 Jan 2021 12:49:04 +0000
Message-ID: <109561.rc559543963@nixpkgs.nixlore.dev>
In-Reply-To: <109561.patch.0123d8c4c29f@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev> <109561.patch.0123d8c4c29f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#discussion_r559543963
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/matrix-dendrite/default.nix b/pkgs/servers/matrix-dendrite/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +    repo = "dendrite";
> +    rev = "v${version}";
> +    sha256 = "0390z5pavhw4jnnd3ddxhp09r4zfl9wp6lj35ks6vjl23fxxw66w";
> +  };
> +
> +  vendorSha256 = "1fjkjjhhm83qlh3mj4nda3r6qnrz3izscxjxgbl7j81w0c2qqkfi";
> +
> +  meta = with lib; {

Platforms?
