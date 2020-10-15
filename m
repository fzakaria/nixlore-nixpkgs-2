From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] corectrl: init at 1.1.1
Date: Thu, 15 Oct 2020 01:11:51 +0000
Message-ID: <100536.rc505107136@nixpkgs.nixlore.dev>
In-Reply-To: <100536.patch.846266d9af5f@nixpkgs.nixlore.dev>
References: <100536@nixpkgs.nixlore.dev> <100536.patch.846266d9af5f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100536#discussion_r505107136
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/corectrl/default.nix b/pkgs/applications/misc/corectrl/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +    '';
> +    licenses = licenses.gpl3Plus;
> +    platforms = platforms.linux;
> +  };
> +}
> +# TODO: remind upstream that libdrm is not detected at configure time
> +# TODO: add vulkaninfo and glxinfo to $PATH
> +# TODO: http://ix.io/2AKo

Can someone help me here, please? I have tried to test it, but the application hangs until be C-c'ed.

```kf.auth: Tried to start an invalid action:  "org.corectrl.helper.init"```

http://ix.io/2AKo
