From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-credential-keepassxc: init at 0.10.1
Date: Tue, 15 Nov 2022 22:36:54 +0000
Message-ID: <198774.rc1023324988@nixpkgs.nixlore.dev>
In-Reply-To: <198774.patch.626e0a13a326@nixpkgs.nixlore.dev>
References: <198774@nixpkgs.nixlore.dev> <198774.patch.626e0a13a326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198774#discussion_r1023324988
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git-credential-keepassxc/default.nix b/pkgs/applications/version-management/git-and-tools/git-credential-keepassxc/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +      (and shell scripts) to get/store logins from/to KeePassXC.
> +      It communicates with KeePassXC using keepassxc-protocol which is
> +      originally designed for browser extensions.
> +    '';
> +    homepage = "https://github.com/Frederick888/git-credential-keepassxc";
> +    license = licenses.gpl3Plus;
> +    maintainers = with maintainers; [ fgaz ];
> +    platforms = platforms.all;

```suggestion
```

buildRustPackage defaults to unix.
