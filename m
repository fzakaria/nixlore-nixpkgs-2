From: "ElnuDev" <ElnuDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: protonmail-bridge Get version_linux.json context canceled error
Date: Thu, 06 Jul 2023 00:14:14 +0000
Message-ID: <241787.c1622720981@nixpkgs.nixlore.dev>
In-Reply-To: <241787@nixpkgs.nixlore.dev>
References: <241787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241787#issuecomment-1622720981
X-GitHub-Login: ElnuDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is the full error. This is the full console output:

```console
[elnu@elnu:~]$ protonmail-bridge
INFO[0000] Migrating keychain helper                    
NAME:
   ProtonMailBridge - Proton Mail IMAP and SMTP Bridge

USAGE:
   ProtonMailBridge [global options] command [command options] [arguments...]

COMMANDS:
   help, h  Shows a list of commands or help for one command

GLOBAL OPTIONS:
   --cpu-prof, -p               Generate CPU profile (default: false)
   --mem-prof, -m               Generate memory profile (default: false)
   --log-level value, -l value  Set the log level (one of panic, fatal, error, warn, info, debug)
   --grpc, -g                   Start the gRPC service (default: false)
   --cli, -c                    Start the command line interface (default: false)
   --noninteractive, -n         Start the app in non-interactive mode (default: false)
   --log-imap value             Enable logging of IMAP communications (all|client|server) (may contain decrypted data!)
   --log-smtp                   Enable logging of SMTP communications (may contain decrypted data!) (default: false)
   --help, -h                   show help
ERRO[Jul  5 17:12:02.728] Get "https://proton.me/download/bridge/version_linux.json": context canceled, Attempt 1 
FATA[Jul  5 17:12:02.728] no frontend specified, use --cli, --grpc or --noninteractive
```

I installed it in my configuration (via home manager), and just launched it in my terminal. I didn't press Ctrl+C or anything, it just instantaneously gave the output (not really any wait before the error came up). Thanks!
