From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] misc/vscode-extensions: improve scripts for updating VSC extensions
Date: Wed, 26 May 2021 07:31:45 +0000
Message-ID: <113280.rc639470726@nixpkgs.nixlore.dev>
In-Reply-To: <113280.rc638483734@nixpkgs.nixlore.dev>
References: <113280@nixpkgs.nixlore.dev> <113280.rc638483734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113280#discussion_r639470726
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/vscode.section.md b/doc/languages-frameworks/vscode.section.md
> @@ -0,0 +1,121 @@
> [...]
> +  }];
> +  vscode-with-extensions = pkgs.vscode-with-extensions.override {
> +    vscodeExtensions = extensions;
> +  };
> +in
> +{
> +  environment.systemPackages = [
> +    vscode-with-extensions

I'll take care of this later today and also add some info about your recent PRs about buildFSHUserEnv for VSCode, thanks fo the review :confetti_ball:
