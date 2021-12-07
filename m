From: "michzappa" <michzappa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] f1viewer: init at 2.4.0
Date: Tue, 07 Dec 2021 22:30:55 +0000
Message-ID: <148349.rc764410926@nixpkgs.nixlore.dev>
In-Reply-To: <148349.rc761954132@nixpkgs.nixlore.dev>
References: <148349@nixpkgs.nixlore.dev> <148349.rc761954132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148349#discussion_r764410926
X-GitHub-Login: michzappa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/f1viewer/default.nix b/pkgs/applications/video/f1viewer/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  };
> +
> +  vendorSha256 = "4pQ8NT0mh3w7naHEHh2w6Csop0uitlWClZ95VlYaPW0=";
> +
> +  meta = with lib; {
> +    description = "TUI for F1TV.";
> +    homepage = "https://github.com/SoMuchForSubtlety/f1viewer";
> +    license = licenses.gpl3;

Right, so I see a repo such as https://github.com/robbert-vdh/diopser, packaged as `diopser` in nixpkgs, contains GPL3 license in its repo and has such a disclaimer(? wrong word) in its files. So I understand that that is gpl3Plus. In the case of f1viewer I do not see such a disclaimer in files, and the blurb at line 637 of the license is not actually part of the license itself but instead part of the recommendation to add these disclaimers(? again, there is probably a better word) to the files. So for this package I would be on board with changing the license back to gpl3Only.
