From: "michzappa" <michzappa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] f1viewer: init at 2.4.0
Date: Tue, 07 Dec 2021 23:18:42 +0000
Message-ID: <148349.rc764433880@nixpkgs.nixlore.dev>
In-Reply-To: <148349.rc761954132@nixpkgs.nixlore.dev>
References: <148349@nixpkgs.nixlore.dev> <148349.rc761954132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148349#discussion_r764433880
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

Done. I think that was the last of the review feedback, thank you both. Anything else need to be done before merge? There's apparently an outstanding requested change I don't know how to get rid of, but it was addressed.
