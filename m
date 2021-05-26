From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exploitdb: init at 2021-05-22
Date: Wed, 26 May 2021 01:01:36 +0000
Message-ID: <124209.rc639331059@nixpkgs.nixlore.dev>
In-Reply-To: <124209.patch.0d2a8033a953@nixpkgs.nixlore.dev>
References: <124209@nixpkgs.nixlore.dev> <124209.patch.0d2a8033a953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124209#discussion_r639331059
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/exploitdb/default.nix b/pkgs/tools/security/exploitdb/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +    cp ./.searchsploit_rc $out/bin
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/offensive-security/exploitdb";
> +    description = "Archive of public exploits and corresponding vulnerable software";
> +    license = with licenses; [gpl2Plus gpl3Plus mit];
> +    maintainers = [ maintainers.applePrincess ];

```suggestion
    license = with licenses; [ gpl2Plus gpl3Plus mit ];
    maintainers = with maintainers; [ applePrincess ];
```
