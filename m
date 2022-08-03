From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] paros: init at 3.2.13
Date: Wed, 03 Aug 2022 18:16:25 +0000
Message-ID: <185031.rc936997245@nixpkgs.nixlore.dev>
In-Reply-To: <185031.patch.bc1984636c8e@nixpkgs.nixlore.dev>
References: <185031@nixpkgs.nixlore.dev> <185031.patch.bc1984636c8e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185031#discussion_r936997245
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/paros/default.nix b/pkgs/tools/security/paros/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +      --add-flags "-jar $out/share/${pname}/paros.jar"
> +
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "HTTP/HTTPS proxy for assessing web application vulnerabilities";
> +    longDescription = "A Java based HTTP/HTTPS proxy for assessing web application vulnerability. It supports editing/viewing HTTP messages on-the-fly. Other featuers include spiders, client certificate, proxy-chaining, intelligent scanning for XSS and SQL injections etc.";

Please split this across multiple lines.
