From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Missing stdlibc++.so.6
Date: Mon, 21 Sep 2020 07:18:36 +0000
Message-ID: <98233.c695945624@nixpkgs.nixlore.dev>
In-Reply-To: <98233@nixpkgs.nixlore.dev>
References: <98233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98233#issuecomment-695945624
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also, the "cheating" way to fix this is:

```
nix-shell -p steam-run --run "steam-run code"
```

However, it will download a lot of dependencies.
