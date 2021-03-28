From: "wandersoncferreira" <wandersoncferreira@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hey-mail: init at 1.1.0
Date: Sun, 28 Mar 2021 22:48:44 +0000
Message-ID: <117878.rc602944832@nixpkgs.nixlore.dev>
In-Reply-To: <117878.rc602937138@nixpkgs.nixlore.dev>
References: <117878@nixpkgs.nixlore.dev> <117878.rc602937138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117878#discussion_r602944832
X-GitHub-Login: wandersoncferreira
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/hey-mail/default.nix b/pkgs/applications/networking/mailreaders/hey-mail/default.nix
> @@ -0,0 +1,121 @@
> [...]
> +
> +  nativeBuildInputs = [
> +    squashfsTools
> +    makeWrapper
> +  ];
> +
> +  dontStrip = true;
> +  dontPatchELF = true;

No harm caused. Removing from latest.
