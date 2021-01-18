From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dlx: cleanup
Date: Mon, 18 Jan 2021 13:10:20 +0000
Message-ID: <93655.rc559556248@nixpkgs.nixlore.dev>
In-Reply-To: <93655.patch.bfe788a6e497@nixpkgs.nixlore.dev>
References: <93655@nixpkgs.nixlore.dev> <93655.patch.bfe788a6e497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93655#discussion_r559556248
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/dlx/default.nix b/pkgs/misc/emulators/dlx/default.nix
> @@ -1,31 +1,28 @@
> [...]
> -    homepage = "http://www.davidviner.com/dlx.php";
> -    description = "DLX Simulator";
> -    license = stdenv.lib.licenses.gpl2;
> -    platforms = stdenv.lib.platforms.linux;
> +  meta = with stdenv.lib; {
> +    homepage = "https://www.davidviner.com/dlx.html?name=DLX+Simulator";
> +    description = "An DLX simulator written in C";
> +    license = licenses.gpl2;

Plus or only?
