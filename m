From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.clion: fix build
Date: Tue, 05 Apr 2022 00:43:04 +0000
Message-ID: <166320.c1088155571@nixpkgs.nixlore.dev>
In-Reply-To: <166320@nixpkgs.nixlore.dev>
References: <166320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166320#issuecomment-1088155571
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
/nix/store/lkk0hf9h4x85mb4lrsf2sh25qm2i4n18-stdenv-linux/setup: line 87: cd: /nix/store/fyljfiy02bmhrvh8qix3mv4w29hza739-clion-2021.3.3/clion: No such file or directory
error: builder for '/nix/store/1n2pgr75gqj5p9pcf9ic4a7hh6gs3s49-clion-2021.3.3.drv' failed with exit code 1
```

And again broken on master.
