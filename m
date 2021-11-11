From: "doyougnu" <doyougnu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] Update Release Notes 21.11, adding Dyalog APL to interpreters
Date: Thu, 11 Nov 2021 17:30:06 +0000
Message-ID: <137054.rc747690340@nixpkgs.nixlore.dev>
In-Reply-To: <137054.rc703974748@nixpkgs.nixlore.dev>
References: <137054@nixpkgs.nixlore.dev> <137054.rc703974748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137054#discussion_r747690340
X-GitHub-Login: doyougnu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/dyalog/default.nix b/pkgs/development/interpreters/dyalog/default.nix
> @@ -0,0 +1,65 @@
> [...]
> +                  --set SESSION_FILE $out/default.dse
> +
> +      ln -s $out/dyalog $out/bin/dyalog
> +    '';
> +
> +  meta = with lib; {
> +    description = "The Dyalog APL Programming Language";
> +    maintainers = with maintainers; [ "doyougnu" ];

resolved in https://github.com/NixOS/nixpkgs/pull/137054/commits/9bfb5697a4d4c58fb669101ca5a2edf234b68076
