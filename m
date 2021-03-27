From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] miniserve: 0.12.0 -> 0.12.1
Date: Sat, 27 Mar 2021 17:51:56 +0000
Message-ID: <117807.r622689711@nixpkgs.nixlore.dev>
In-Reply-To: <117807@nixpkgs.nixlore.dev>
References: <117807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117807#pullrequestreview-622689711
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/117807#issuecomment-808769118)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-117807]$ ./results/miniserve/bin/miniserve 
miniserve v0.12.1
Notice: miniserve has been invoked without an explicit path so it will serve the current directory.
      Invoke with -h|--help to see options or invoke as `miniserve .` to hide this advice.
Starting server in 3… 2… 1… 
Serving path /home/nix-pkgs/.cache/nixpkgs-review/pr-117807 at http://[::]:8080, http://127.0.0.1:8080

Quit by pressing CTRL-C
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
