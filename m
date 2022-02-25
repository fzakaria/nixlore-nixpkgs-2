From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mercurial.withExtensions: deprecate phases
Date: Fri, 25 Feb 2022 10:01:10 +0000
Message-ID: <161543.rc814633638@nixpkgs.nixlore.dev>
In-Reply-To: <161543.patch.8142ba3e889e@nixpkgs.nixlore.dev>
References: <161543@nixpkgs.nixlore.dev> <161543.patch.8142ba3e889e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161543#discussion_r814633638
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/mercurial/default.nix b/pkgs/applications/version-management/mercurial/default.nix
> @@ -180,7 +180,7 @@ in
>          buildInputs = self.buildInputs ++ self.propagatedBuildInputs;
>          nativeBuildInputs = self.nativeBuildInputs;
>  
> -        phases = [ "installPhase" "installCheckPhase" ];

I think we need todo something with the none standard `installCheckPhase`.
