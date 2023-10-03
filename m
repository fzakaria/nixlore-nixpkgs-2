From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dosbox-x: init at v2023.10.06
Date: Tue, 03 Oct 2023 13:30:49 +0000
Message-ID: <258301.rc1344112545@nixpkgs.nixlore.dev>
In-Reply-To: <258301.patch.464c8ec98ff0@nixpkgs.nixlore.dev>
References: <258301@nixpkgs.nixlore.dev> <258301.patch.464c8ec98ff0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258301#discussion_r1344112545
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/emulators/dosbox-x/default.nix b/pkgs/applications/emulators/dosbox-x/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +
> +  postInstall = ''
> +    wrapProgram $out/bin/dosbox-x \
> +      --prefix PATH : ${lib.makeBinPath [ yad ]}
> +  '';
> +
> +  meta = {
> +    homepage = "https://github.com/joncampbell123/dosbox-x";

Since it has an actual website and not just a GitHub repo:
```suggestion
    homepage = "https://dosbox-x.com";
```
