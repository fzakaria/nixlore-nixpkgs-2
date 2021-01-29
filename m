From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ijq: init at 0.2.3
Date: Fri, 29 Jan 2021 01:07:51 +0000
Message-ID: <110809.rc566512907@nixpkgs.nixlore.dev>
In-Reply-To: <110809.rc565722435@nixpkgs.nixlore.dev>
References: <110809@nixpkgs.nixlore.dev> <110809.rc565722435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110809#discussion_r566512907
X-GitHub-Login: fabaff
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

According to the [file header](https://git.sr.ht/~gpanders/ijq/tree/master/item/main.go#L6) it's `gpl3Plus`.
