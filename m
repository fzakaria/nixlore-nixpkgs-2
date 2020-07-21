From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add Redox OS as a target
Date: Tue, 21 Jul 2020 19:15:26 +0000
Message-ID: <93568.rc458329733@nixpkgs.nixlore.dev>
In-Reply-To: <93568.patch.60fd049b6552@nixpkgs.nixlore.dev>
References: <93568@nixpkgs.nixlore.dev> <93568.patch.60fd049b6552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93568#discussion_r458329733
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/inspect.nix b/lib/systems/inspect.nix
> @@ -33,7 +33,7 @@ rec {
>  
>      isBSD          = { kernel = { families = { inherit (kernelFamilies) bsd; }; }; };
>      isDarwin       = { kernel = { families = { inherit (kernelFamilies) darwin; }; }; };
> -    isUnix         = [ isBSD isDarwin isLinux isSunOS isCygwin ];
> +    isUnix         = [ isBSD isDarwin isLinux isSunOS isCygwin isRedox ];

I'm not sure to what standard we hold `isUnix` to, but this is a good way to find out.
