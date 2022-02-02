From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fulcrum: init at 1.6.0
Date: Wed, 02 Feb 2022 11:25:28 +0000
Message-ID: <157687.rc797509210@nixpkgs.nixlore.dev>
In-Reply-To: <157687.patch.d77eae8f75ca@nixpkgs.nixlore.dev>
References: <157687@nixpkgs.nixlore.dev> <157687.patch.d77eae8f75ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157687#discussion_r797509210
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/fulcrum/default.nix b/pkgs/applications/blockchains/fulcrum/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  buildInputs = [ qtbase rocksdb zeromq ];
> +
> +  meta = with lib; {
> +    description = "Fast & nimble SPV server for Bitcoin Cash & Bitcoin BTC";
> +    homepage = "https://github.com/cculianu/Fulcrum";
> +    maintainers = with maintainers; [ prusnak ];
> +    license = licenses.mit;

Seems to be GPLv3: https://github.com/cculianu/Fulcrum/blob/master/LICENSE.txt
