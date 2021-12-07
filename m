From: "michzappa" <michzappa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] f1viewer: init at 2.4.0
Date: Tue, 07 Dec 2021 21:59:04 +0000
Message-ID: <148349.rc764393678@nixpkgs.nixlore.dev>
In-Reply-To: <148349.rc761954132@nixpkgs.nixlore.dev>
References: <148349@nixpkgs.nixlore.dev> <148349.rc761954132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148349#discussion_r764393678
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

I admittedly am not very sure what a “gpl3Plus” license looks like in a repo, so I went along with the suggestion. But it does look like the repo includes specifically gpl3. When I get home I’ll try to find an example of gpl3Plus to get a better idea of the difference.
