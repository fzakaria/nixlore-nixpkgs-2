From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetbrains: jdk improvements
Date: Thu, 17 Feb 2022 15:15:13 +0000
Message-ID: <158640.rc809159788@nixpkgs.nixlore.dev>
In-Reply-To: <158640.rc809126471@nixpkgs.nixlore.dev>
References: <158640@nixpkgs.nixlore.dev> <158640.rc809126471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158640#discussion_r809159788
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/jetbrains/common.nix b/pkgs/applications/editors/jetbrains/common.nix
> @@ -82,10 +82,10 @@ with stdenv; lib.makeOverridable mkDerivation (rec {
>          libnotify
>        ] ++ extraLdPath)}" \
>        ${lib.concatStringsSep " " extraWrapperArgs} \
> -      --set JDK_HOME "$jdk" \

no it uses ` --set ${hiName}_JDK "$jdk" \` to run the ide
