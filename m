From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] open-interpreter: init at 0.1.2
Date: Mon, 11 Sep 2023 12:00:46 +0000
Message-ID: <254431.rc1321440108@nixpkgs.nixlore.dev>
In-Reply-To: <254431.patch.e38bce9d300e@nixpkgs.nixlore.dev>
References: <254431@nixpkgs.nixlore.dev> <254431.patch.e38bce9d300e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254431#discussion_r1321440108
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tokentrim/default.nix b/pkgs/development/python-modules/tokentrim/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  pythonImportsCheck = [ "tokentrim" ];
> +
> +  meta = with lib; {
> +    description = "Easily trim 'messages' arrays for use with GPTs";
> +    homepage = "https://github.com/KillianLucas/tokentrim";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];

Please add yourself.
