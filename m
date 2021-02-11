From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.vivid: Mark unbroken & disable tests
Date: Thu, 11 Feb 2021 13:48:41 +0000
Message-ID: <112761.rc574513555@nixpkgs.nixlore.dev>
In-Reply-To: <112761.rc574465788@nixpkgs.nixlore.dev>
References: <112761@nixpkgs.nixlore.dev> <112761.rc574465788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112761#discussion_r574513555
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -1572,4 +1572,7 @@ self: super: {
>    # This is fixed on lens master. Remove this override on assert fail.
>    lens = assert super.lens.version == "4.19.2"; doJailbreak (dontCheck super.lens);
>  
> +  # Test suite fails, upstream not reachable for simple fix (not responsive on github)

Ah, that's unfortunate.

I think this looks good as-is, then.  I was able to successfully compile on Linux.

Thanks for getting this working!
