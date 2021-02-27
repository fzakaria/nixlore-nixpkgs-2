From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: init at 3.1.3.925
Date: Sat, 27 Feb 2021 12:44:42 +0000
Message-ID: <114162.rc584117234@nixpkgs.nixlore.dev>
In-Reply-To: <114162.rc581445077@nixpkgs.nixlore.dev>
References: <114162@nixpkgs.nixlore.dev> <114162.rc581445077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114162#discussion_r584117234
X-GitHub-Login: mausch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/aws-workspaces/default.nix b/pkgs/applications/networking/remote/aws-workspaces/default.nix
> @@ -0,0 +1,60 @@
> [...]
> +  version = "3.1.0.813";
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    makeWrapper
> +  ];
> +
> +  dontStrip = true;

BTW this is the case with most (all?) .NET applications. Haven't looked into why.
