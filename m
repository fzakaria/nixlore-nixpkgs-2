From: "dblsaiko" <dblsaiko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.mgt19937.typst-preview: 0.6.0 -> 0.6.1
Date: Thu, 13 Jul 2023 20:30:17 +0000
Message-ID: <243232.c1634869122@nixpkgs.nixlore.dev>
In-Reply-To: <243232@nixpkgs.nixlore.dev>
References: <243232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243232#issuecomment-1634869122
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 243232` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- typst-ws

`typst-ws --help` works, `typst-ws fonts` gives:
```
% typst-ws fonts
[2023-07-13T20:29:03Z INFO  typst_ws] Arguments: CliArguments {
        font_paths: [],
        root: None,
        data_plane_host: None,
        control_plane_host: None,
        static_file_host: None,
        static_file_path: None,
        command: Fonts(
            FontsCommand {
                variants: false,
            },
        ),
    }
thread 'main' panicked at 'internal error: entered unreachable code', src/main.rs:81:18
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```
