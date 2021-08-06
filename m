From: "myme" <myme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webex: init at version 41.7.0.19440
Date: Fri, 06 Aug 2021 11:46:52 +0000
Message-ID: <129851.rc684171495@nixpkgs.nixlore.dev>
In-Reply-To: <129851.rc674431020@nixpkgs.nixlore.dev>
References: <129851@nixpkgs.nixlore.dev> <129851.rc674431020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129851#discussion_r684171495
X-GitHub-Login: myme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/webex/default.nix b/pkgs/applications/networking/instant-messengers/webex/default.nix
> @@ -0,0 +1,95 @@
> [...]
> +
> +  unpackPhase = ''
> +    7z x $src
> +    mv Webex_ubuntu/opt .
> +  '';
> +
> +  dontPatchELF = true;
> +  dontStrip    = true;

Might be leftovers from testing. Thanks for pointing it out. I'll see if it's actually necessary or not.
