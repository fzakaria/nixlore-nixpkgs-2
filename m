From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ps-rs: init at 6.5.0
Date: Sun, 19 Mar 2023 20:33:55 +0000
Message-ID: <221183.rc1141464600@nixpkgs.nixlore.dev>
In-Reply-To: <221183.rc1141026513@nixpkgs.nixlore.dev>
References: <221183@nixpkgs.nixlore.dev> <221183.rc1141026513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221183#discussion_r1141464600
X-GitHub-Login: SuperSandro2000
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

buildRustPackage already sets this and IIRC packages without a platform only get build for linux.
