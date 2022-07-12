From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tym: init at 3.3.0
Date: Tue, 12 Jul 2022 13:33:34 +0000
Message-ID: <176276.c1181766960@nixpkgs.nixlore.dev>
In-Reply-To: <176276@nixpkgs.nixlore.dev>
References: <176276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176276#issuecomment-1181766960
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/.cache/nixpkgs-review/pr-176276]$ ./results/tym/bin/tym  --version
version 3.3.0

(tym:386291): GLib-GIO-CRITICAL **: 13:32:36.745: g_application_quit: assertion 'G_IS_APPLICATION (application)' failed

(tym:386291): GLib-GObject-CRITICAL **: 13:32:36.745: g_object_unref: assertion 'G_IS_OBJECT (object)' failed

[nix-shell:~/.cache/nixpkgs-review/pr-176276]$ ./results/tym/bin/tym  --help
Usage:
  tym [OPTION?] tym command line

Help Options:
  -h, --help                        Show help options

Application Options:
  -v, --version                     Show version
  -u, --use=<path>                  <path> to config file. Set 'NONE' to start without loading config
  -t, --theme=<path>                <path> to theme file. Set 'NONE' to start without loading theme
  -i, --id=<id>                     <id> to use in the new instance
  -s, --signal=<signal name>        <signal name> to send via DBus
  -c, --call=<method name>          <method name> to call via DBus
  -p, --param=<param>               param with which is called method via DBus
  -d, --dest=<dest id>              <dest id> to send signal/call method($TYM_ID is default)
  --isolated                        Start as an isolated instance
  -e, --shell=<shell>               Shell to use in the terminal
  --term=                           Value to override $TERM
  --title=                          Window title
  --font=                           Font to render(e.g. 'Ubuntu Mono 12')
  --icon=                           Name of window icon
  --role=                           Unique identifier for the window
  --cursor_shape=                   'block', 'ibeam' or 'underline'
  --cursor_blink_mode=              'system', 'on' or 'off'
  --cjk_width=                      'narrow' or 'wide'
  --background_image=               path to background image
  --uri_schemes=                    URI schemes to be highlighted and clickable
  --width=<int>                     Initial columns
  --height=<int>                    Initial rows
  --scale=<int>                     Font scale in percent
  --padding_horizontal=<int>        Horizontal padding
  --padding_vertical=<int>          Vertical padding
  --scrollback_length=<int>         Scrollback buffer length
  --ignore_default_keymap           Whether to use default keymap
  --autohide                        Whether to hide mouse cursor when key is pressed
  --silent                          Whether to beep when bell sequence is sent
  --color_window_background=        value of color_window_background
  --color_background=               value of color_background
  --color_foreground=               value of color_foreground
  --color_bold=                     value of color_bold
  --color_cursor=                   value of color_cursor
  --color_cursor_foreground=        value of color_cursor_foreground
  --color_highlight=                value of color_highlight
  --color_highlight_foreground=     value of color_highlight_foreground
  --color_0..15=                    value of color_0 .. color_15
```
