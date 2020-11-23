From: "wez" <wez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wezterm: initial package
Date: Mon, 23 Nov 2020 21:22:48 +0000
Message-ID: <104704.rc529004924@nixpkgs.nixlore.dev>
In-Reply-To: <104704.rc528980616@nixpkgs.nixlore.dev>
References: <104704@nixpkgs.nixlore.dev> <104704.rc528980616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104704#discussion_r529004924
X-GitHub-Login: wez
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

the license is [MIT](https://github.com/wez/wezterm/blob/master/LICENSE.md).  There are some compiled in fonts that are [OFL](https://github.com/wez/wezterm/blob/master/assets/fonts/LICENSE_OFL.txt).  Binary distributions on Windows and macOS include code (libEGL) under the [ANGLE](https://raw.githubusercontent.com/wez/wezterm/master/licenses/ANGLE.md) license.
