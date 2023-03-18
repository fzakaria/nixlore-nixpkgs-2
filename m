From: "mrene" <mrene@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ps-rs: init at 6.5.0
Date: Sat, 18 Mar 2023 14:31:33 +0000
Message-ID: <221183.rc1141027582@nixpkgs.nixlore.dev>
In-Reply-To: <221183.rc1141026513@nixpkgs.nixlore.dev>
References: <221183@nixpkgs.nixlore.dev> <221183.rc1141026513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221183#discussion_r1141027582
X-GitHub-Login: mrene
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/git-ps-rs/default.nix b/pkgs/development/tools/git-ps-rs/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +  buildInputs = [ openssl dbus libgpg-error ];
> +
> +  meta = with lib; {
> +    description = "Tool for working with a stack of patches";
> +    homepage = "https://git-ps.sh/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ alizter ];

Packages without platforms don't get built in the binary cache
