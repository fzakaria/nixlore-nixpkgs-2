From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudfoundry-cli: 6.51.0 -> 7.0.1
Date: Sun, 23 Aug 2020 22:30:37 +0000
Message-ID: <94030.rc475275154@nixpkgs.nixlore.dev>
In-Reply-To: <94030.rc475274701@nixpkgs.nixlore.dev>
References: <94030@nixpkgs.nixlore.dev> <94030.rc475274701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94030#discussion_r475275154
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/cloudfoundry-cli/default.nix b/pkgs/development/tools/cloudfoundry-cli/default.nix
> @@ -35,7 +42,7 @@ buildGoPackage rec {
>  
>    installPhase = ''
>      install -Dm555 out/cf "$out/bin/cf"
> -    installShellCompletion --bash "$src/ci/installers/completion/cf"
> +    installShellCompletion --bash $bashCompletionScript

It seems to work for me as cf7, and that's what the official deb packages built by pivotal seem to put it under.
