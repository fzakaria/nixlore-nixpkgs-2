From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] f1viewer: init at 2.4.0
Date: Tue, 07 Dec 2021 22:12:17 +0000
Message-ID: <148349.rc764400969@nixpkgs.nixlore.dev>
In-Reply-To: <148349.rc761954132@nixpkgs.nixlore.dev>
References: <148349@nixpkgs.nixlore.dev> <148349.rc761954132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148349#discussion_r764400969
X-GitHub-Login: dotlambda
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

Developers are advised to include a sentence like the above at the top of every source code file. Only some include the part "or (at your option) any later version."
