From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ubports-click: init at 22-02-2023
Date: Sat, 25 Feb 2023 10:19:55 +0000
Message-ID: <218182.r1314478923@nixpkgs.nixlore.dev>
In-Reply-To: <218182@nixpkgs.nixlore.dev>
References: <218182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218182#pullrequestreview-1314478923
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

```
[nix-shell:~/.cache/nixpkgs-review/pr-218182-1]$ click framework list

** (process:41825): WARNING **: 11:18:05.192: Failed to load shared library 'libclick-0.4.so.0' referenced by the typelib: libclick-0.4.so.0: cannot open shared object file: No such file or directory
Traceback (most recent call last):
  File "/nix/store/6lmrhdwar7ihhfyf2ggflhwcidqgwwvl-python3.10-click-22-02-2023/bin/..click-wrapped-wrapped", line 111, in <module>
    sys.exit(main())
  File "/nix/store/6lmrhdwar7ihhfyf2ggflhwcidqgwwvl-python3.10-click-22-02-2023/bin/..click-wrapped-wrapped", line 107, in main
    return mod.run(args)
  File "/nix/store/6lmrhdwar7ihhfyf2ggflhwcidqgwwvl-python3.10-click-22-02-2023/bin/../click_package/commands/framework.py", line 71, in run
    return args.func(parser, args)
  File "/nix/store/6lmrhdwar7ihhfyf2ggflhwcidqgwwvl-python3.10-click-22-02-2023/bin/../click_package/commands/framework.py", line 26, in list
    for framework in Click.Framework.get_frameworks():
gi.repository.GLib.GError: g-invoke-error-quark: Could not locate click_framework_get_frameworks: libclick-0.4.so.0: cannot open shared object file: No such file or directory (1)
```
The `..click-wrapped-wrapped` double-wrapping also isn't too nice here.
