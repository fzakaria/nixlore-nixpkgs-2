From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] epilys-bb: init at unstable-2020-12-04
Date: Sun, 04 Jun 2023 04:58:48 +0000
Message-ID: <235799.rc1216192888@nixpkgs.nixlore.dev>
In-Reply-To: <235799.rc1216013309@nixpkgs.nixlore.dev>
References: <235799@nixpkgs.nixlore.dev> <235799.rc1216013309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235799#discussion_r1216192888
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/epilys-bb/default.nix b/pkgs/tools/system/epilys-bb/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  cargoHash = "sha256-lVxdTv5H0AGpLZFi1z5XNIjKbMYhp5k3ipw54YCw62s=";
> +
> +  meta = with lib; {
> +    description = "clean simple fast process viewer";
> +    homepage = "https://nessuent.xyz/bb.html";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ cafkafk ];
> +  };

Thanks for the thorough review! I went with the latter approach, since it doesn't look like it will be stabilized soon.

I'm unsure if/how I should test that this works on `aarch64-linux`?
