From: "ProofOfKeags" <ProofOfKeags@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] faraday: init at 0.2.3
Date: Tue, 11 May 2021 18:25:09 +0000
Message-ID: <122477.rc630422908@nixpkgs.nixlore.dev>
In-Reply-To: <122477.rc629726599@nixpkgs.nixlore.dev>
References: <122477@nixpkgs.nixlore.dev> <122477.rc629726599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122477#discussion_r630422908
X-GitHub-Login: ProofOfKeags
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -27532,6 +27532,8 @@ in
>  
>    exodus = callPackage ../applications/blockchains/exodus { };
>  
> +  faraday = callPackage ../applications/blockchains/faraday.nix { };

this is not how the rest of the file tree appears to work.
