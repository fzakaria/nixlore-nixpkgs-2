From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kalk: init at 0.5.4
Date: Tue, 01 Jun 2021 04:38:07 +0000
Message-ID: <125145.rc642775897@nixpkgs.nixlore.dev>
In-Reply-To: <125145.patch.9d753df87bc9@nixpkgs.nixlore.dev>
References: <125145@nixpkgs.nixlore.dev> <125145.patch.9d753df87bc9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125145#discussion_r642775897
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/kalk/default.nix b/pkgs/tools/misc/kalk/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  postInstall = ''
> +    moveToOutput "lib" "$lib"
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://kalk.strct.net";
> +    changelog = "https://github.com/PaddiM8/kalk/releases";

Use https://github.com/PaddiM8/kalk/releases/tag/v${version} instead
