From: "mausch" <mausch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-workspaces: init at 3.1.3.925
Date: Tue, 23 Feb 2021 22:54:29 +0000
Message-ID: <114162.rc581449259@nixpkgs.nixlore.dev>
In-Reply-To: <114162.rc581445077@nixpkgs.nixlore.dev>
References: <114162@nixpkgs.nixlore.dev> <114162.rc581445077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114162#discussion_r581449259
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

Yep, a very good reason actually: it crashes at startup when I do it :smile: 
`Failed to create CoreCLR, HRESULT: 0x80004005`
