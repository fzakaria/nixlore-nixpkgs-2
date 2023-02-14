From: "M3chanism" <M3chanism@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Lutris Battle.net Install fails due to `curl`.
Date: Tue, 14 Feb 2023 06:06:04 +0000
Message-ID: <214375.c1429171001@nixpkgs.nixlore.dev>
In-Reply-To: <214375@nixpkgs.nixlore.dev>
References: <214375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214375#issuecomment-1429171001
X-GitHub-Login: M3chanism
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS n00b here. Would it be possible to use the 'lutris.override' syntax to give the lutris package access to winetricks until the problem is fixed?

Exact same output as Industrial by the way, no matter what game I try to install (Star Citizen, WOW, Overwatch 2):
```
lutris-wrapper: /home/justinr/.local/share/lutris/runtime/winetricks/winetricks
Started initial process 865842 from /home/justinr/.local/share/lutris/runtime/winetricks/winetricks --unattended arial
Start monitoring process.
curl: symbol lookup error: /lib/libcurl.so.4: undefined symbol: nghttp2_option_set_no_rfc9113_leading_and_trailing_ws_validation
------------------------------------------------------
warning: Github down? version '' doesn't appear to be a valid version
------------------------------------------------------
Executing mkdir -p /home/justinr/lutris
------------------------------------------------------
warning: You are using a 64-bit WINEPREFIX. Note that many verbs only install 32-bit versions of packages. If you encounter problems, please retest in a clean 32-bit WINEPREFIX before reporting a bug.
------------------------------------------------------
Using winetricks 20220411-next - sha256sum: 50b745d7f46ead56fd0c9e6d753d53ea0ae368c988434c25d65fec66307e5d4f with wine-7.2-1-g1f8837bdccd (Staging) and WINEARCH=win64
Executing w_do_call arial
Executing mkdir -p /home/justinr/lutris
------------------------------------------------------
warning: You are using a 64-bit WINEPREFIX. Note that many verbs only install 32-bit versions of packages. If you encounter problems, please retest in a clean 32-bit WINEPREFIX before reporting a bug.
------------------------------------------------------
Executing load_arial 
Executing cd /home/justinr/.cache/winetricks/corefonts
Downloading https://mirrors.kernel.org/gentoo/distfiles/arial32.exe to /home/justinr/.cache/winetricks/corefonts
curl: symbol lookup error: /lib/libcurl.so.4: undefined symbol: nghttp2_option_set_no_rfc9113_leading_and_trailing_ws_validation
curl: symbol lookup error: /lib/libcurl.so.4: undefined symbol: nghttp2_option_set_no_rfc9113_leading_and_trailing_ws_validation
curl: symbol lookup error: /lib/libcurl.so.4: undefined symbol: nghttp2_option_set_no_rfc9113_leading_and_trailing_ws_validation
Executing cd /home/justinr/.cache/winetricks/corefonts
Downloading https://web.archive.org/web/2000/https://mirrors.kernel.org/gentoo/distfiles/arial32.exe to /home/justinr/.cache/winetricks/corefonts
curl: symbol lookup error: /lib/libcurl.so.4: undefined symbol: nghttp2_option_set_no_rfc9113_leading_and_trailing_ws_validation
------------------------------------------------------
warning: Downloading https://web.archive.org/web/2000/https://mirrors.kernel.org/gentoo/distfiles/arial32.exe failed
------------------------------------------------------
Initial process has exited (return code: 256)
Monitored process exited.
Exit with return code 256
```
