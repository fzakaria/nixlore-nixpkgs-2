From: "scalavision" <scalavision@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] truvari: 2.1.1 -> 4.0.0
Date: Tue, 11 Apr 2023 16:27:56 +0000
Message-ID: <225098.rc1163066598@nixpkgs.nixlore.dev>
In-Reply-To: <225098.rc1160982724@nixpkgs.nixlore.dev>
References: <225098@nixpkgs.nixlore.dev> <225098.rc1160982724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225098#discussion_r1163066598
X-GitHub-Login: scalavision
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/truvari/default.nix b/pkgs/applications/science/biology/truvari/default.nix
> @@ -1,42 +1,69 @@
> [...]
> +, htslib
>  }:
>  
> -python3Packages.buildPythonApplication rec {
> +let
> +  ssshtest = fetchFromGitHub {
> +    owner = "ryanlayer";
> +    repo = "ssshtest";

Thanks, really nice work! 😊
