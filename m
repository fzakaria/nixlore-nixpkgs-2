From: "zendo" <zendo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] notes: init at 2.2.0
Date: Tue, 11 Apr 2023 00:19:28 +0000
Message-ID: <223554.rc1162185341@nixpkgs.nixlore.dev>
In-Reply-To: <223554.rc1162168004@nixpkgs.nixlore.dev>
References: <223554@nixpkgs.nixlore.dev> <223554.rc1162168004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223554#discussion_r1162185341
X-GitHub-Login: zendo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/notes/default.nix b/pkgs/applications/office/notes/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +  buildInputs = [
> +    qtbase
> +  ];
> +
> +  meta = with lib; {
> +    description = "A fast and beautiful note-taking app";
> +    homepage = "https://www.get-notes.com";

`downloadLink` does not exist.
