From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-caller: init at 2.2.3
Date: Sun, 02 May 2021 06:32:50 +0000
Message-ID: <121471.rc624640290@nixpkgs.nixlore.dev>
In-Reply-To: <121471.patch.51ba5aa59048@nixpkgs.nixlore.dev>
References: <121471@nixpkgs.nixlore.dev> <121471.patch.51ba5aa59048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121471#discussion_r624640290
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/proton-caller/default.nix b/pkgs/misc/emulators/proton-caller/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +
> +  outputs = [ "out" "man" ];
> +
> +  postInstall = ''
> +    installManPage manual/proton-call.6
> +  '';
> +
> +  doCheck = true;

```suggestion
```
Tests are enabled by default
