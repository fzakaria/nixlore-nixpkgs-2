From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] feed2imap-go: init at 1.6.0
Date: Sun, 16 Apr 2023 16:03:48 +0000
Message-ID: <222690.rc1167969365@nixpkgs.nixlore.dev>
In-Reply-To: <222690.rc1167957089@nixpkgs.nixlore.dev>
References: <222690@nixpkgs.nixlore.dev> <222690.rc1167957089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222690#discussion_r1167969365
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/feedreaders/feed2imap-go/default.nix b/pkgs/applications/networking/feedreaders/feed2imap-go/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  };
> +
> +  vendorHash = "sha256-dtui0eChZXTrvprX3py/xCGmbHUYhk7nCHQ9pwBMHRY=";
> +
> +  postInstall = ''
> +    # Move the print-cache tool out of the PATH, seems to be an internal development tool
> +    mkdir $out/libexec
> +    mv $out/bin/print-cache $out/libexec

Resolved, the binary should be deleted. Updated and squashed this branch.
