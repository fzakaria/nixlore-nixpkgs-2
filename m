From: "neosimsim" <neosimsim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: fix code snippet for installing Agda
Date: Fri, 22 Jan 2021 17:35:15 +0000
Message-ID: <110491.rc562792476@nixpkgs.nixlore.dev>
In-Reply-To: <110491.rc562714283@nixpkgs.nixlore.dev>
References: <110491@nixpkgs.nixlore.dev> <110491.rc562714283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110491#discussion_r562792476
X-GitHub-Login: neosimsim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/agda.section.md b/doc/languages-frameworks/agda.section.md
> @@ -4,7 +4,7 @@
> 
>  Agda can be installed from `agda`:
>  ```
> -$ nix-env -iA agda
> +$ nix-env -f '<nixpkgs>' -iA agda

> This depends on how one has set up their nixpkgs channels (if at all). So maybe add a sentence "..., assuming you have a `nixpkgs-channel` called `nixpkgs`.

IMO one can assume they know, if they changed the default channel.
