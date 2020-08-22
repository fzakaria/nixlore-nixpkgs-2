From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] swtpm: init at 0.3.1
Date: Sat, 22 Aug 2020 14:24:30 +0000
Message-ID: <89143.rc475095985@nixpkgs.nixlore.dev>
In-Reply-To: <89143.patch.3ceb5efad98d@nixpkgs.nixlore.dev>
References: <89143@nixpkgs.nixlore.dev> <89143.patch.3ceb5efad98d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89143#discussion_r475095985
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/swtpm/default.nix b/pkgs/applications/virtualization/swtpm/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Libtpms-based TPM emulator with socket, character device, and Linux CUSE interface.";
> +    homepage = "https://github.com/stefanberger/swtpm";
> +    license = licenses.bsd3;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ ];

please add yourself as a maintainer. adding packages without a maintainer is frowned upon
