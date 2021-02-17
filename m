From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] swtpm: init at 0.5.2
Date: Wed, 17 Feb 2021 08:23:56 +0000
Message-ID: <113362.rc577409429@nixpkgs.nixlore.dev>
In-Reply-To: <113362.patch.ac87ecd581a8@nixpkgs.nixlore.dev>
References: <113362@nixpkgs.nixlore.dev> <113362.patch.ac87ecd581a8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113362#discussion_r577409429
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/swtpm/default.nix b/pkgs/tools/security/swtpm/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +    "man"
> +  ];
> +
> +  meta = {
> +    description = "Libtpms-based TPM emulator";
> +    homepage = https://github.com/stefanberger/swtpm;
> +    license = stdenv.lib.licenses.bsd3;
> +    maintainers = [ stdenv.lib.maintainers.baloo ];

```suggestion
  meta = with lib; {
    description = "Libtpms-based TPM emulator";
    homepage = https://github.com/stefanberger/swtpm;
    license = licenses.bsd3;
    maintainers = [ maintainers.baloo ];
```
