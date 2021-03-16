From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: Add back qtWrapperArgs
Date: Tue, 16 Mar 2021 15:35:50 +0000
Message-ID: <116408.rc595288871@nixpkgs.nixlore.dev>
In-Reply-To: <116408.rc595184569@nixpkgs.nixlore.dev>
References: <116408@nixpkgs.nixlore.dev> <116408.rc595184569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116408#discussion_r595288871
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nextcloud-client/default.nix b/pkgs/applications/networking/nextcloud-client/default.nix
> @@ -55,6 +55,10 @@ mkDerivation rec {
>      sqlite
>    ];
>  
> +  qtWrapperArgs = [
> +    "--prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libsecret ]}"

@zseri, can you explain what these changes do?
