From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: initial package
Date: Thu, 26 Nov 2020 01:46:26 +0000
Message-ID: <104704.rc530727325@nixpkgs.nixlore.dev>
In-Reply-To: <104704.rc528980616@nixpkgs.nixlore.dev>
References: <104704@nixpkgs.nixlore.dev> <104704.rc528980616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104704#discussion_r530727325
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/wezterm/default.nix b/pkgs/applications/terminal-emulators/wezterm/default.nix
> @@ -0,0 +1,87 @@
> [...]
> +  # prevent further changes to the RPATH
> +  dontPatchELF = true;
> +
> +  meta = with lib; {
> +    description = "A GPU-accelerated cross-platform terminal emulator and multiplexer written by @wez and implemented in Rust";
> +    homepage = "https://wezfurlong.org/wezterm";
> +    # license = licenses.angle;
> +    maintainers = with maintainers; [ ];

I would just add all three licenses but I am not 100% sure.
