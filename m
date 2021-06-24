From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: fix source name
Date: Thu, 24 Jun 2021 11:01:22 +0000
Message-ID: <127996.rc657845810@nixpkgs.nixlore.dev>
In-Reply-To: <127996@nixpkgs.nixlore.dev>
References: <127996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127996#discussion_r657845810
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/vscode/vscodium.nix b/pkgs/applications/editors/vscode/vscodium.nix
> @@ -34,6 +34,7 @@ in
>      version = "1.57.1";
>      pname = "vscodium";
>  
> +    sourceExecutableName = "codium";
>      executableName = "codium";

isn't this a duplicate with executableName?
