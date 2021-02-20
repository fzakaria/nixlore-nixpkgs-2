From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] wordlists: init at unstable-2020-11-23
Date: Sat, 20 Feb 2021 04:25:45 +0000
Message-ID: <104712.rc579592863@nixpkgs.nixlore.dev>
In-Reply-To: <104712.rc579194392@nixpkgs.nixlore.dev>
References: <104712@nixpkgs.nixlore.dev> <104712.rc579194392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104712#discussion_r579592863
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/wordlists/dirbuster.nix b/pkgs/tools/security/wordlists/dirbuster.nix
> @@ -0,0 +1,29 @@
> [...]
> +    unzip -j $downloadedFile ${pname}-${version}/directory-list-\*.txt -d $out/share/${shared}
> +  '';
> +
> +  passthru = { inherit shared; };
> +
> +  meta = with lib; {
> +    homepage = "https://sourceforge.net/projects/dirbuster/";
> +    license = licenses.gpl2;

The software itself it lgpl2only. If the lists have that header please mark them as that.
