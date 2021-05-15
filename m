From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Sat, 15 May 2021 07:35:22 +0000
Message-ID: <122068.c841616124@nixpkgs.nixlore.dev>
In-Reply-To: <122068@nixpkgs.nixlore.dev>
References: <122068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122068#issuecomment-841616124
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see `-lm`, just not `-ldl`. At least for 5.1

```
gcc -o luxio-5.1 -O2 -Wall -I/nix/store/pcnik44dabgs7k8gx58c77hsx7g8zc83-lua-5.1.5/include  -lrt lua-5.1.c luxio-5.1.o -L/nix/store/pcnik44dabgs7k8gx58c77hsx7g8zc83-lua-5.1.5/lib -llua -lm
```
