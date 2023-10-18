From: "heywoodlh" <heywoodlh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] jetporch init at unstable-2023-10-16
Date: Wed, 18 Oct 2023 22:20:25 +0000
Message-ID: <258879.rc1364619742@nixpkgs.nixlore.dev>
In-Reply-To: <258879.rc1363790957@nixpkgs.nixlore.dev>
References: <258879@nixpkgs.nixlore.dev> <258879.rc1363790957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258879#discussion_r1364619742
X-GitHub-Login: heywoodlh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/jetporch/default.nix b/pkgs/tools/admin/jetporch/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  version = "0.0.1";
> +
> +  src = fetchFromSourcehut {
> +    owner = "jetporch";
> +    repo = "jetporch";
> +    rev = "v${version}";
> +    hash = "sha256-Gp/HnCM/+1wroC8gLRdm2BY/qadboPQyirYYvL7fED8=";
> +  };

@FliegendeWurst can you check the amended commit now? Let me know if that works. 

(Thank you for the thoughtful review, btw)
