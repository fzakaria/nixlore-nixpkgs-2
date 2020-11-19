From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourceInputCompletionHook: init
Date: Thu, 19 Nov 2020 08:49:20 +0000
Message-ID: <104225.rc526687736@nixpkgs.nixlore.dev>
In-Reply-To: <104225.patch.409a3b39e94e@nixpkgs.nixlore.dev>
References: <104225@nixpkgs.nixlore.dev> <104225.patch.409a3b39e94e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104225#discussion_r526687736
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -161,6 +161,8 @@ in
>      deps = [ innoextract file-rename ]; }
>      ../build-support/setup-hooks/gog-unpack.sh;
>  
> +  sourceInputCompletionHook = callPackage ../shells/hooks/sourceInputCompletionHook { };

explicitly state `ShellHook`?
