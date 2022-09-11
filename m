From: "ranfdev" <ranfdev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueprint-compiler: 0.2.0 -> 0.4.0
Date: Sun, 11 Sep 2022 07:05:33 +0000
Message-ID: <190223.c1242901946@nixpkgs.nixlore.dev>
In-Reply-To: <190223@nixpkgs.nixlore.dev>
References: <190223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190223#issuecomment-1242901946
X-GitHub-Login: ranfdev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For some reason `video-trimmer` doesn't build.
```
error: builder for '/nix/store/3q20a29gsqfwv95i3pid2z7cjl0jk54m-video-trimmer-0.7.1.drv' failed with exit code 1;
       last 10 log lines:
       >     from .lsp import LanguageServer
       >   File "/nix/store/1ni6rqbzmgrvd9pah4rq2rz6vhlvjpwa-blueprint-compiler-0.4.0/lib/python3.10/site-packages/blueprintcompiler/lsp.py", line 24, in <module>
       >     from .completions import complete
       >   File "/nix/store/1ni6rqbzmgrvd9pah4rq2rz6vhlvjpwa-blueprint-compiler-0.4.0/lib/python3.10/site-packages/blueprintcompiler/completions.py", line 22, in <module>
       >     from . import gir, language
       >   File "/nix/store/1ni6rqbzmgrvd9pah4rq2rz6vhlvjpwa-blueprint-compiler-0.4.0/lib/python3.10/site-packages/blueprintcompiler/gir.py", line 24, in <module>
       >     import gi # type: ignore
       > ModuleNotFoundError: No module named 'gi'
       > [21/23] Generating data/org.gnome.gitlab.YaLTeR.VideoTrimmer.metainfo.xml with a custom command
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/3q20a29gsqfwv95i3pid2z7cjl0jk54m-video-trimmer-0.7.1.drv'.
error: 1 dependencies of derivation '/nix/store/hcd1hfx7fvhzcz09lxs3ixybbd5im0pj-review-shell.drv' failed to build
```
The app `dialect` builds fine though
