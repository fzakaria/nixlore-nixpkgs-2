From: "tmarkovski" <tmarkovski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trinsic-cli: init at 1.1.0
Date: Thu, 18 Nov 2021 17:25:45 +0000
Message-ID: <146458.c973091960@nixpkgs.nixlore.dev>
In-Reply-To: <146458@nixpkgs.nixlore.dev>
References: <146458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146458#issuecomment-973091960
X-GitHub-Login: tmarkovski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> All package related commits should be squashed into the first, and adding the maintainer to the general maintainers file should be called `maintainers: add tmarkovski`.
> 
> Unfortunately when running the program I'm getting weird errors:
> 
> ```
> $ ./results/trinsic-cli/bin/trinsic wallet
> thread 'main' panicked at 'Unrecognized command', src/parser/wallet.rs:35:9
> note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
> ```
> 
> The config and help subcommands work.

Thanks @legendofmiracles, I'll address the noted. The correct wallet subcommand is `trinsic wallet create --name legendofmiracles`, you can then follow it with `trinsic wallet search`. Other command `trinsic config --show`.
We will be updating the CLI functionality to better report, and most of our guides are coming from a docs site https://docs-v2.trinsic.cid/
