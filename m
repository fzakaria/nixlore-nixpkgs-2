From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] ungoogled-chromium: 85.0.4183.102-1 -> 86.0.4240.111-1
Date: Fri, 06 Nov 2020 12:10:32 +0000
Message-ID: <103011.rc518711964@nixpkgs.nixlore.dev>
In-Reply-To: <103011.patch.05cb5ede4a53@nixpkgs.nixlore.dev>
References: <103011@nixpkgs.nixlore.dev> <103011.patch.05cb5ede4a53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103011#discussion_r518711964
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/ungoogled-chromium/default.nix b/pkgs/applications/networking/browsers/ungoogled-chromium/default.nix
> @@ -162,13 +151,6 @@ let
>        ''
>      else browser;
>  
> -  optionalVaapiFlags = if useVaapi # TODO: Remove after 20.09:

This removal part of a commit that was cherry-picked, but I think it's fine considering ungoogled-chromium was never a part of NixOS 20.03, unlike chromium, so this error doesn't really serve a purpose.
