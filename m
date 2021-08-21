From: "hrhino" <hrhino@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] I8kutils: init at c993fb1da1bba5c2cd2860c1aa6c3916b4de77e4
Date: Sat, 21 Aug 2021 03:22:17 +0000
Message-ID: <132337.c903046736@nixpkgs.nixlore.dev>
In-Reply-To: <132337@nixpkgs.nixlore.dev>
References: <132337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132337#issuecomment-903046736
X-GitHub-Login: hrhino
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also, I have a Dell Precision M6800 and running `ik8ctl` gives me what I assume is sane output:
```
[nix-shell:~/.cache/nixpkgs-review/pr-132337/nixpkgs]$ i8kctl 
1.0 A16 (null) 51 0 1 0 2307 -1 -1
```
but (even as root) this doesn't appear to affect the fan speed at all:
```
[nix-shell:~/.cache/nixpkgs-review/pr-132337/nixpkgs]$ sudo i8kctl fan 2 2
0 1
[nix-shell:~/.cache/nixpkgs-review/pr-132337/nixpkgs]$ sudo i8kctl fan 2 2
0 1
```

Am I holding it wrong?
