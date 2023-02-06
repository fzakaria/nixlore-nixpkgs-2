From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] tvbrowser: fix, update, build from source, add small test
Date: Mon, 06 Feb 2023 21:50:52 +0000
Message-ID: <210902.rc1097957900@nixpkgs.nixlore.dev>
In-Reply-To: <210902.patch.e2e9dc92d86a@nixpkgs.nixlore.dev>
References: <210902@nixpkgs.nixlore.dev> <210902.patch.e2e9dc92d86a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210902#discussion_r1097957900
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/tvbrowser/default.nix b/pkgs/applications/misc/tvbrowser/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  meta = with lib; {
> +    description = "Electronic TV Program Guide";
> +    downloadPage = "https://www.tvbrowser.org/index.php?id=tv-browser";
> +    homepage = "https://www.tvbrowser.org/";
> +    changelog = "https://www.tvbrowser.org/index.php?id=news";
> +    sourceProvenance = with sourceTypes; [ binaryBytecode fromSource ];
> +    license = licenses.gpl3Plus;
> +    mainProgram = pname;

mainProgram defaults to pname and that default should not be repeated.
