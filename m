From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.adblock: init at 0.4.0
Date: Sun, 03 Jan 2021 02:09:56 +0000
Message-ID: <108271.c753556778@nixpkgs.nixlore.dev>
In-Reply-To: <108271@nixpkgs.nixlore.dev>
References: <108271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108271#issuecomment-753556778
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could you also add support for the `updateScript`? This makes it easy to upgrade it in future.
> 
> I believe:
> 
> ```nix
>   passthru = {
>     updateScript = nix-update-script {
>       attrPath = pname;
>     };
>   };
> ```
> 
> Should do the trick.

Most packages to not have this because it can be easily done with nix-update. updateScript's are usually needed for packages which are non trivial to update.
