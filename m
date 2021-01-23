From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] agda: fix code snippet for installing Agda
Date: Sat, 23 Jan 2021 16:20:04 +0000
Message-ID: <110491.rc563170547@nixpkgs.nixlore.dev>
In-Reply-To: <110491.rc562714283@nixpkgs.nixlore.dev>
References: <110491@nixpkgs.nixlore.dev> <110491.rc562714283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110491#discussion_r563170547
X-GitHub-Login: turion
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

> How about updating the installation command in Agda manual, adding a reference to the Nix manual section and replacing the command in the Nix manual with a reference to Nix search (like @turion suggested)?

Sounds good :)
