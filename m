From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ijq: init at 0.2.3
Date: Wed, 27 Jan 2021 23:53:38 +0000
Message-ID: <110809.rc565722435@nixpkgs.nixlore.dev>
In-Reply-To: <110809.patch.63a6651bf78d@nixpkgs.nixlore.dev>
References: <110809@nixpkgs.nixlore.dev> <110809.patch.63a6651bf78d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110809#discussion_r565722435
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/ijq/default.nix b/pkgs/development/tools/ijq/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    wrapProgram "$out/bin/ijq" \
> +      --prefix PATH : "${lib.makeBinPath [ jq ]}"
> +  '';
> +
> +  meta = with lib; {
> +    description = "Interactive wrapper for jq";
> +    homepage = "https://git.sr.ht/~gpanders/ijq";
> +    license = licenses.gpl3;

gpl3Only or gpl3Plus?
