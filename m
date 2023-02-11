From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quivira: init at 4.1
Date: Sat, 11 Feb 2023 17:54:03 +0000
Message-ID: <167228.rc1103671046@nixpkgs.nixlore.dev>
In-Reply-To: <167228.rc1103670993@nixpkgs.nixlore.dev>
References: <167228@nixpkgs.nixlore.dev> <167228.rc1103670993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167228#discussion_r1103671046
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/quivira/default.nix b/pkgs/data/fonts/quivira/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  # recursiveHash needs to be true because $out is going to be a directory.
> +  recursiveHash = true;
> +  postFetch = ''
> +    install -D $downloadedFile $out/share/fonts/opentype/Quivira.otf
> +  '';
> +
> +  sha256 = "Hhl+0Oc5DDohOpBbEARMunMYCpr6nn4X6RgpQeEksNo=";
> +  meta = {

This change makes it easier to write the next lines, this is not mandatory for this PR.
