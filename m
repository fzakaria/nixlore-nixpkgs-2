From: "ORichterSec" <ORichterSec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hexbinhex: init at 1.1
Date: Fri, 25 Aug 2023 14:45:18 +0000
Message-ID: <245844.rc1305759616@nixpkgs.nixlore.dev>
In-Reply-To: <245844.rc1304390328@nixpkgs.nixlore.dev>
References: <245844@nixpkgs.nixlore.dev> <245844.rc1304390328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245844#discussion_r1305759616
X-GitHub-Login: ORichterSec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/hexbinhex/default.nix b/pkgs/tools/misc/hexbinhex/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    cp ./nistoddball2bin $out/bin
> +    runHook postInstall
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/dj-on-github/hexbinhex";
> +    description = ''Six utility programs to convert between hex, binary, ascii-binary
> +      and the oddball NIST format for 90B testing.'';

I have changed it how you suggested. This does look better.
