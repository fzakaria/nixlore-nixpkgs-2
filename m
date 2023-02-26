From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wmenu: init at 0.1.2
Date: Sun, 26 Feb 2023 08:04:57 +0000
Message-ID: <218300.c1445293185@nixpkgs.nixlore.dev>
In-Reply-To: <218300@nixpkgs.nixlore.dev>
References: <218300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218300#issuecomment-1445293185
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Eken-beep 

Hi, thank you for your PR

for me however this derivation doesnt build 
```
error: builder for '/nix/store/gljq62cddal8n00z5fjcb6fqkljg0dbl-wmenu-0.1.2.drv' failed with exit code 1;
       last 10 log lines:
       > [10/12] Compiling C object wmenu.p/pool-buffer.c.o
       > [11/12] Compiling C object wmenu.p/main.c.o
       > FAILED: wmenu.p/main.c.o
       > gcc -Iwmenu.p -I. -I.. -Iprotocols -I/nix/store/mvhiwg7wkacdmi6p6j1sb3sm4ww3mq6z-cairo-1.16.0-dev/include/cairo -I/nix/store/ag35f2gsrl7j8paxdcv2jhr6h35h2n10-freetype-2.12.1-dev/include/freetype2 -I/nix/store/ag35f2gsrl7j8paxdcv2jhr6h35h2n10-freetype-2.12.1-dev/include -I/nix/store/qxfdxjwd1n8izbn5csg6bm925zfzibhv-glib-2.74.3-dev/include -I/nix/store/qxfdxjwd1n8izbn5csg6bm925zfzibhv-glib-2.74.3-dev/include/glib-2.0 -I/nix/store/jzh15bi6zablx3d9s928w3lgqy6and91-glib-2.74.3/lib/glib-2.0/include -I/nix/store/vffghgqfw7md3jg7qclnbfy2afzri65l-pango-1.50.12-dev/include/pango-1.0 -I/nix/store/bd3x5n8mrmhz65c81xi8m669kixhgp7v-harfbuzz-6.0.0-dev/include/harfbuzz -I/nix/store/g0lx8manh822bg118ycj9wyzz8l1fdxn-wayland-1.21.0-dev/include -I/nix/store/xdp0mvpqydy5b81xhfi4hq51zw4sx0z1-libxkbcommon-1.5.0-dev/include -fdiagnostics-color=always -D_FILE_OFFSET_BITS=64 -Wall -Winvalid-pch -Wextra -Werror -std=c11 '-DVERSION="0.1.2"' -Wno-missing-field-initializers -Wno-unused-parameter -Wundef -Wvla -MD -MQ wmenu.p/main.c.o -MF wmenu.p/main.c.o.d -o wmenu.p/main.c.o -c ../main.c
       > ../main.c: In function 'keypress':
       > ../main.c:761:17: error: '__builtin_strncpy' specified bound 8192 equals destination size [-Werror=stringop-truncation]
       >   761 |                 strncpy(state->text, state->selection->text, sizeof state->text);
       >       |                 ^
       > cc1: all warnings being treated as errors
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/gljq62cddal8n00z5fjcb6fqkljg0dbl-wmenu-0.1.2.drv'.
error: 1 dependencies of derivation '/nix/store/759dapkqa9b71ijk1bi44dp3wma7krgw-review-shell.drv' failed to build

```

if this PR is still work in progress please mark it as draft,

other feedback is commits and commit messages need to meet contribution guidelines, outlines in the [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
