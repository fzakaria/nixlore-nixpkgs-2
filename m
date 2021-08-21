From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inputplug: init at 0.4.0
Date: Sat, 21 Aug 2021 14:52:15 +0000
Message-ID: <134949.rc693363598@nixpkgs.nixlore.dev>
In-Reply-To: <134949.patch.de85b9bb8f93@nixpkgs.nixlore.dev>
References: <134949@nixpkgs.nixlore.dev> <134949.patch.de85b9bb8f93@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134949#discussion_r693363598
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/X11/inputplug/default.nix b/pkgs/tools/X11/inputplug/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  cargoHash = "sha256:161kz47d4psfvh0vm98k8qappg50lpsw1ybyy7s3g3bp6ivfz8jv";
> +
> +  postInstall = "installManPage inputplug.1";
> +
> +  meta = with lib; {
> +    description = "Monitor XInput events and run arbitrary scripts on hierarchy change events";
> +    homepage = "https://github.com/andrewshadura/inputplug";
> +    license = with licenses; [ mit ];

```suggestion
    license = licenses.mit;
```
