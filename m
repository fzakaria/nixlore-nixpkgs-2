From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Monitor Control 4.1.0
Date: Wed, 28 Dec 2022 08:10:30 +0000
Message-ID: <208042.rc1058141088@nixpkgs.nixlore.dev>
In-Reply-To: <208042.patch.a8cfa9b5a306@nixpkgs.nixlore.dev>
References: <208042@nixpkgs.nixlore.dev> <208042.patch.a8cfa9b5a306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208042#discussion_r1058141088
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/monitorcontrol/default.nix b/pkgs/applications/misc/monitorcontrol/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  installPhase = ''
> +    mkdir -p "$out/Applications/MonitorControl.app"
> +    cp -R . "$out/Applications/MonitorControl.app"
> +  '';
> +
> +  meta = with lib; {
> +    description =
> +      "Controls your external display brightness and volume and shows native OSD. Use menulet sliders or the keyboard, including native Apple keys!";

See the nixpkgs manual for instructions for writing package descriptions:
https://nixos.org/manual/nixpkgs/stable/#var-meta-description

```suggestion
    description = "A macOS system extension to control brightness and volume of external displays with native OSD";
    longDescription = "Controls your external display brightness and volume and shows native OSD. Use menulet sliders or the keyboard, including native Apple keys!";
```
