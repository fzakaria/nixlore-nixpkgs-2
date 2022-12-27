From: "djanatyn" <djanatyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fend: 1.1.1 -> 1.1.3
Date: Tue, 27 Dec 2022 03:44:41 +0000
Message-ID: <198803.r1230325583@nixpkgs.nixlore.dev>
In-Reply-To: <198803@nixpkgs.nixlore.dev>
References: <198803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198803#pullrequestreview-1230325583
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works well on my NixOS machine:
```
❯ uname -smr
Linux 6.0.0 x86_64
❯ /nix/store/mscyqck0f368f9rzn0ip269x5rczf91a-fend-1.1.3/bin/fend --version
1.1.3
❯ /nix/store/mscyqck0f368f9rzn0ip269x5rczf91a-fend-1.1.3/bin/fend
> @plain_number 5 m / (3 s)
1.6666666666
```

Reviewed-by: djanatyn <djanatyn@users.noreply.github.com>
