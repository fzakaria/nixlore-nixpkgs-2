From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mautrix-googlechat: init at 0.4.0
Date: Sat, 26 Nov 2022 13:29:37 +0000
Message-ID: <202953.c1328046857@nixpkgs.nixlore.dev>
In-Reply-To: <202953@nixpkgs.nixlore.dev>
References: <202953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202953#issuecomment-1328046857
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

interested in testing this. 
nixpkgs-review pr 202953 fails with
```
Automatic merge went well; stopped before committing as requested
error: undefined variable 'ruamel_yaml'

       at /home/teto/.cache/nixpkgs-review/pr-202953/nixpkgs/pkgs/servers/mautrix-googlechat/default.nix:44:5:

           43|     asyncpg
           44|     ruamel_yaml
             |     ^
           45|     CommonMark
```
