From: "necrophcodr" <necrophcodr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sil-q: init at 1.5.0
Date: Sun, 12 Jun 2022 17:51:18 +0000
Message-ID: <177331.c1153245892@nixpkgs.nixlore.dev>
In-Reply-To: <177331@nixpkgs.nixlore.dev>
References: <177331@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177331#issuecomment-1153245892
X-GitHub-Login: necrophcodr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tried running this using `nix run` and it may be ideal to add `mainProgram = "sil"` as well (please see https://nixos.org/manual/nix/unstable/command-ref/new-cli/nix3-run.html#description for more unformation on this). Additionally, when running it after building it, it simply produces the following message:

```
./result/bin/sil: Cannot create the '~/.sil/apex/scores.raw' file!

The 'lib' directory is probably missing or broken.
Perhaps the archive was not extracted correctly.
See the manual for more information.
```

Am I missing something here?
