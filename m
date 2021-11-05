From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] makeWrapperAuto: init (declarative wrappers - RFC0075)
Date: Fri, 05 Nov 2021 14:59:47 +0000
Message-ID: <144722.rc743736990@nixpkgs.nixlore.dev>
In-Reply-To: <144722.patch.240f8fe8ce4b@nixpkgs.nixlore.dev>
References: <144722@nixpkgs.nixlore.dev> <144722.patch.240f8fe8ce4b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144722#discussion_r743736990
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -676,6 +676,8 @@ with pkgs;
>    makeWrapper = makeSetupHook { deps = [ dieHook ]; substitutions = { shell = targetPackages.runtimeShell; }; }
>                                ../build-support/setup-hooks/make-wrapper.sh;
>  
> +  makeWrapperAuto = callPackage ../build-support/setup-hooks/make-wrapper-auto { };

Is there a better name for this? `makeWrapperAuto` does not really give away what it does.
