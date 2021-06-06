From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pr-tracker: 1.0.0 -> 1.1.0; adopt; add changelog
Date: Sun, 06 Jun 2021 21:04:27 +0000
Message-ID: <126003.r676902957@nixpkgs.nixlore.dev>
In-Reply-To: <126003@nixpkgs.nixlore.dev>
References: <126003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126003#pullrequestreview-676902957
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Result of `nixpkgs-review pr 126003` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- pr-tracker

Also tested it by running the following command and going to `localhost:8000:
```
systemd-socket-activate -l 0.0.0.0:8000 /nix/store/lb75q0dfgif8f38hdcf3d2mx7ibaddrf-pr-tracker-1.1.0/bin/pr-tracker --path /path/to/nixpkgs --remote upstream --user-agent 'pr-tracker (sumnerevans)' --source-url https://example.com/pr-tracker.tar.gz </path/to/gh_token
```

Reviewed-by: sumnerevans <sumnerevans@users.noreply.github.com>
