From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dduper: init at 0.04
Date: Thu, 21 Jan 2021 23:50:04 +0000
Message-ID: <110393.rc562272693@nixpkgs.nixlore.dev>
In-Reply-To: <110393.patch.91ea8121bbc2@nixpkgs.nixlore.dev>
References: <110393@nixpkgs.nixlore.dev> <110393.patch.91ea8121bbc2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110393#discussion_r562272693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/dduper/default.nix b/pkgs/tools/filesystems/dduper/default.nix
> @@ -0,0 +1,63 @@
> [...]
> +
> +    wrapPythonPrograms
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Block-level out-of-band BTRFS dedupe tool";
> +    homepage = "https://github.com/Lakshmipathi/dduper";
> +    license = licenses.gpl2;

gpl2Only or gpl2Plus?
