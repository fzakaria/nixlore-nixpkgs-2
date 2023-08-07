From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Add derivation for firefox-bin on macOS
Date: Mon, 07 Aug 2023 06:52:10 +0000
Message-ID: <194908.rc1285446939@nixpkgs.nixlore.dev>
In-Reply-To: <194908.rc1285194916@nixpkgs.nixlore.dev>
References: <194908@nixpkgs.nixlore.dev> <194908.rc1285194916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194908#discussion_r1285446939
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/firefox-bin/darwin.nix b/pkgs/applications/networking/browsers/firefox-bin/darwin.nix
> @@ -0,0 +1,77 @@
> [...]
> +  meta = with lib; {
> +    changelog = "https://www.mozilla.org/en-US/firefox/${version}/releasenotes/";
> +    description = "Mozilla Firefox, free web browser (binary package)";
> +    homepage = "https://www.mozilla.org/firefox/";
> +    license = licenses.mpl20;
> +    sourceProvenance = with sourceTypes; [ binaryNativeCode ];
> +    platforms = [ "x86_64-darwin" "aarch64-darwin" ];
> +    hydraPlatforms = [ ];

Basing it off https://github.com/NixOS/nixpkgs/commit/b1a7f33b3927eede727144d1761c0afe61676706
