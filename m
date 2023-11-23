From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Give a more useful error message when running non-nix ELF binaries on NixOS
Date: Thu, 23 Nov 2023 15:41:10 +0000
Message-ID: <208187.c1824634471@nixpkgs.nixlore.dev>
In-Reply-To: <208187@nixpkgs.nixlore.dev>
References: <208187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208187#issuecomment-1824634471
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm in the process of implementing and testing this now.

In the process, I also discovered something interesting. bash has changed the error message it shows in this scenario:
```
bash: ./foo: cannot execute: required file not found
```

Which at least points in roughly the right direction.
