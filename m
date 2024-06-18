From: "widlarizer" <widlarizer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gdb: add system-wide configuration file
Date: Tue, 18 Jun 2024 13:00:40 +0000
Message-ID: <213244.c2176046381@nixpkgs.nixlore.dev>
In-Reply-To: <213244@nixpkgs.nixlore.dev>
References: <213244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213244#issuecomment-2176046381
X-GitHub-Login: widlarizer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are the gdbinit paths valid on NixOS? Is #310856 likely to help? I'm assuming that getting no gdb pretty printers is directly related to these paths
```
(gdb) info pretty-printer
global pretty-printers:
  builtin
    mpx_bound128
```
