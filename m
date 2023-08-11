From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] CertDump: init at 2023-07-12
Date: Fri, 11 Aug 2023 10:05:45 +0000
Message-ID: <243921.rc1291154104@nixpkgs.nixlore.dev>
In-Reply-To: <243921.patch.6abb925f63b8@nixpkgs.nixlore.dev>
References: <243921@nixpkgs.nixlore.dev> <243921.patch.6abb925f63b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243921#discussion_r1291154104
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/CertDump/default.nix b/pkgs/tools/security/CertDump/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +    description = "Dump certificates from PE files in different formats";
> +    homepage = "https://github.com/secana/CertDump";
> +    longDescription = ''
> +      Cross-Platform tool to dump the signing certificate from a Portable Executable (PE) file.
> +    '';
> +    license = licenses.asl20;
> +    maintainers = [ maintainers.baloo ];
> +    platforms = with platforms; (linux ++ darwin);

That's for hydra purposes unix and buildDotnetModule should already set this.
