From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-utils: expose `toExtensionJson`
Date: Fri, 13 Jan 2023 03:41:21 +0000
Message-ID: <210358.rc1068894318@nixpkgs.nixlore.dev>
In-Reply-To: <210358.rc1068171659@nixpkgs.nixlore.dev>
References: <210358@nixpkgs.nixlore.dev> <210358.rc1068171659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210358#discussion_r1068894318
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/extensions/vscode-utils.nix b/pkgs/applications/editors/vscode/extensions/vscode-utils.nix
> @@ -100,10 +99,42 @@ let
> [...]
> +      publisherDisplayName = ext.vscodeExtPublisher;
> +      targetPlatform = "undefined";
> +      isApplicationScoped = false;
> +      updated = false;
> +      isPreReleaseVersion = false;
> +      installedTimestamp = 0;
> +      preRelease = false;
> +    };

I am on insiders so it may so that it generated a different schema.
