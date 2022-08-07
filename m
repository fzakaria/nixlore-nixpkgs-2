From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cinny-desktop: init at 2.1.1
Date: Sun, 07 Aug 2022 11:09:32 +0000
Message-ID: <185427.rc939649098@nixpkgs.nixlore.dev>
In-Reply-To: <185427.patch.712af312579d@nixpkgs.nixlore.dev>
References: <185427@nixpkgs.nixlore.dev> <185427.patch.712af312579d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185427#discussion_r939649098
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix b/pkgs/applications/networking/instant-messengers/cinny-desktop/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    sha256 = "sha256-udjLlYZTqOBTF9H7N6wJnIomFAeQvAczmEp3imE2IGY=";
> +  };
> +
> +  nativeBuildInputs = [
> +    autoPatchelfHook
> +    dpkg
> +  ];
> +

```suggestion

  buildInputs = [
    openssl
    webkitgtk
  ];
```
