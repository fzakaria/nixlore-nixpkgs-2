From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libxcrypt: Build only with strong hashes
Date: Sat, 11 Mar 2023 21:55:42 +0000
Message-ID: <220557.c1465031138@nixpkgs.nixlore.dev>
In-Reply-To: <220557@nixpkgs.nixlore.dev>
References: <220557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220557#issuecomment-1465031138
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with a sha256-crypt hash, and it does complain alright. Migated to yescrypt and the warning was gone.

```
trace: warning: The password hash of user "hexa" may be invalid. You must set a
valid hash or the user will be locked out of their account. Please
check the value of option `users.users."hexa".hashedPassword`.
```
