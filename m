From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gamehub: init at 0.16.3-2
Date: Tue, 14 Jun 2022 19:12:58 +0000
Message-ID: <158044.c1155616607@nixpkgs.nixlore.dev>
In-Reply-To: <158044@nixpkgs.nixlore.dev>
References: <158044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158044#issuecomment-1155616607
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 158044` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- gamehub
```
error: builder for '/nix/store/n64ycpb3z61miivcb8xd8bp53zlqwinr-GameHub-0.16.1-2.drv' failed with exit code 1;
       last 10 log lines:
       >   197 |                       public Style?  style     { get; protected construct set; default = null; }
       >       |                                                     ^~~~~~~~~~~~~~~~~~~~~~~~
       > ../src/data/compat/WineWrap.vala:115.53-115.86: warning: Access to possible `null'. Perform a check or use an unsafe cast.
       >   115 |                           cmd = { "bash", "-c", "./*_wine.sh -dirname=" + (runnable as GOGGame).escaped_name };
       >       |                                                                          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
       > ../src/utils/Utils.vala:723.20-723.35: note: Assignment: Unsafe conversion from `int' to `GameHub.Utils.Logger.ConsoleColor'
       >   723 |                       if(!foreground) color_code += 10;
       >       |                                      ^~~~~~~~~~~~~~~~
       > Compilation failed: 1 error(s), 54 warning(s)
       > ninja: build stopped: subcommand failed.
       For full logs, run 'nix log /nix/store/n64ycpb3z61miivcb8xd8bp53zlqwinr-GameHub-0.16.1-2.drv'.
error: 1 dependencies of derivation '/nix/store/f4dxqxy6463jlc9hhbyjxiffvwn0jyk7-review-shell.drv' failed to build

```
