From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudfoundry-cli: 6.51.0 -> 7.0.1
Date: Sun, 23 Aug 2020 22:25:28 +0000
Message-ID: <94030.rc475274701@nixpkgs.nixlore.dev>
In-Reply-To: <94030.patch.399d85511038@nixpkgs.nixlore.dev>
References: <94030@nixpkgs.nixlore.dev> <94030.patch.399d85511038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94030#discussion_r475274701
X-GitHub-Login: zowoq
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

This is installing the completion as `cf7`, not sure if it needs to be renamed?
