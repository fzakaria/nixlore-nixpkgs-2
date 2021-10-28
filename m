From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zsh: fix `git stash drop` completions
Date: Thu, 28 Oct 2021 02:22:35 +0000
Message-ID: <143242.rc737972720@nixpkgs.nixlore.dev>
In-Reply-To: <143242.rc737972336@nixpkgs.nixlore.dev>
References: <143242@nixpkgs.nixlore.dev> <143242.rc737972336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143242#discussion_r737972720
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/zsh/default.nix b/pkgs/shells/zsh/default.nix
> @@ -21,6 +21,8 @@ stdenv.mkDerivation {
>    patches = [
>      # fix location of timezone data for TZ= completion
>      ./tz_completion.patch
> +    # This commit will be released with the next version of zsh
> +    ./fix-git-stash-drop-completions.patch

Woah, I didn't know about the `excludes` attr, thanks :+1:
