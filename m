From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mold: 0.9.6 -> 1.0.0
Date: Thu, 16 Dec 2021 17:48:13 +0000
Message-ID: <150940.c996042288@nixpkgs.nixlore.dev>
In-Reply-To: <150940@nixpkgs.nixlore.dev>
References: <150940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150940#issuecomment-996042288
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with clang12:

```
clang --ld-path=mold -o main main.c
```
