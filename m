From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpu-screen-recorder: init at 1.0.0
Date: Wed, 23 Mar 2022 02:52:57 +0000
Message-ID: <165351.rc832801476@nixpkgs.nixlore.dev>
In-Reply-To: <165351.patch.9eeffe65adde@nixpkgs.nixlore.dev>
References: <165351@nixpkgs.nixlore.dev> <165351.patch.9eeffe65adde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165351#discussion_r832801476
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix b/pkgs/applications/video/gpu-screen-recorder/gpu-screen-recorder-gtk.nix
> @@ -0,0 +1,46 @@
> [...]
> +    install -Dt $out/bin/ gpu-screen-recorder-gtk
> +    install -Dt $out/share/applications/ gpu-screen-recorder-gtk.desktop
> +
> +    wrapProgram $out/bin/gpu-screen-recorder-gtk --prefix PATH : ${lib.makeBinPath [ gpu-screen-recorder ]}
> +  '';
> +
> +  meta = with lib; {
> +    description = "gtk frontend for gpu-screen-recorder.";

```suggestion
    description = "GTK frontend for gpu-screen-recorder.";
```
