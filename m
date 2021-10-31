From: "steveej" <steveej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Update manuskript to 0.12, add desktop file
Date: Sun, 31 Oct 2021 10:17:00 +0000
Message-ID: <142710.rc739788524@nixpkgs.nixlore.dev>
In-Reply-To: <142710.patch.4fe974795d6a@nixpkgs.nixlore.dev>
References: <142710@nixpkgs.nixlore.dev> <142710.patch.4fe974795d6a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142710#discussion_r739788524
X-GitHub-Login: steveej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/manuskript/default.nix b/pkgs/applications/editors/manuskript/default.nix
> @@ -1,62 +1,73 @@
> [...]
> -    you questions to go deeper. While writing, keep track of notes
> -    about every characters, plot, event, place in your story.
> -
> -    Develop complex characters and keep track of all useful infos.
> -    Create intricate plots, linked to your characters, and use them to
> -    outline your story. Organize your ideas about the world your
> -    characters live in.
> +    installPhase = ''

i'd put the `let desktopItem ... in ...` here directly, which would also avoid reformatting the whole file.
