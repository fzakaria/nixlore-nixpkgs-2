From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-cursor: init at 2.0.0
Date: Wed, 16 Aug 2023 21:50:22 +0000
Message-ID: <249423.rc1296464740@nixpkgs.nixlore.dev>
In-Reply-To: <249423.rc1296193191@nixpkgs.nixlore.dev>
References: <249423@nixpkgs.nixlore.dev> <249423.rc1296193191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249423#discussion_r1296464740
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/google-cursor/default.nix b/pkgs/data/icons/google-cursor/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +    mkdir -p $out/share/icons
> +    cp -r GoogleDot-* $out/share/icons
> +  '';
> +
> +  meta = with lib; {
> +    description = "An opensource cursor theme inspired by Google.";
> +    homepage = "https://github.com/ful1e5/Google_Cursor";
> +    license = licenses.gpl3;

For reference: Upstream, instead of taking the example from the license text and applying it to their code files like the text tells them to - presumably since the source in question mostly consists of graphical data - [has instead opted for filling in the placeholders in the example from the license text](https://github.com/ful1e5/Google_Cursor/blob/ed1ef928e327117b294af66a1a8c68da28e0a8e3/LICENSE#L629-L658)?

They kept the "or any later version" bit there, so we're going with `gpl3Plus` for now? :woman_shrugging:
