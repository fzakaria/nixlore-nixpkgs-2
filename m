From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vsh: init at 0.7.2
Date: Sat, 28 Nov 2020 02:04:34 +0000
Message-ID: <99565.rc531821734@nixpkgs.nixlore.dev>
In-Reply-To: <99565.patch.f37c654c8fc2@nixpkgs.nixlore.dev>
References: <99565@nixpkgs.nixlore.dev> <99565.patch.f37c654c8fc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99565#discussion_r531821734
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vsh/default.nix b/pkgs/tools/misc/vsh/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "HashiCorp Vault interactive shell";
> +    homepage = https://github.com/fishi0x01/vsh;
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ fishi0x01 ];
> +    platforms = platforms.linux ++ platforms.darwin;

Missed that the first round. That is the default for buildGoModule and must only be set if it is smaller. Eg only linux or darwin.
