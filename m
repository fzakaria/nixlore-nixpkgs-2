From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssh-ident: switch to python3 interpreter
Date: Thu, 30 Jul 2020 20:52:25 +0000
Message-ID: <92912.r458747801@nixpkgs.nixlore.dev>
In-Reply-To: <92912@nixpkgs.nixlore.dev>
References: <92912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92912#pullrequestreview-458747801
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:/home/jon/.cache/nixpkgs-review/pr-92912]$ ./results//ssh-ident/bin/ssh-ident --help
ssh-ident found '/nix/store/qhhq7ijxplzzb1ridynqxj5ffphhgbn5-ssh-ident-2016-04-21/bin/ssh-ident' as the next command to run.
Based on argv[0] (./results//ssh-ident/bin/ssh-ident), it seems like this will create a
loop.

Please use BINARY_SSH, BINARY_DIR, or change the way
ssh-ident is invoked (eg, a different argv[0]) to make
it work correctly.
```
looks like wrapping needs to change
