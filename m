From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openboard: init at 1.6.1
Date: Mon, 26 Apr 2021 08:57:13 +0000
Message-ID: <120701.rc620102836@nixpkgs.nixlore.dev>
In-Reply-To: <120701.rc620085322@nixpkgs.nixlore.dev>
References: <120701@nixpkgs.nixlore.dev> <120701.rc620085322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120701#discussion_r620102836
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/openboard/default.nix b/pkgs/applications/graphics/openboard/default.nix
> @@ -0,0 +1,116 @@
> [...]
> +  postFixup = ''
> +    makeWrapper $out/opt/openboard/OpenBoard $out/bin/OpenBoard \
> +      "''${qtWrapperArgs[@]}"
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "Cross-platform interactive whiteboard application intended for use in a classroom setting";

I think this is better too, I use OB to write my personal notes, not in a classroom :)
Though reviewers may want to keep the original description.
