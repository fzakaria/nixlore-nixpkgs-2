From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lokalise2: init at 2.6.0
Date: Fri, 31 Jul 2020 16:00:28 +0000
Message-ID: <93546.rc463696050@nixpkgs.nixlore.dev>
In-Reply-To: <93546.patch.5dac01f4e663@nixpkgs.nixlore.dev>
References: <93546@nixpkgs.nixlore.dev> <93546.patch.5dac01f4e663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93546#discussion_r463696050
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/lokalise2-cli/default.nix b/pkgs/tools/misc/lokalise2-cli/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +
> +  postInstall = ''
> +    mv $out/bin/lokalise-cli-2-go $out/bin/lokalise2
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://lokalise.com";
> +    description = "Translation platform for developers. Upload language files, translate, integrate via API.";

The folks at Lokalise have yet to provide a license lokalise/lokalise-cli-2-go#38 :shrug:
