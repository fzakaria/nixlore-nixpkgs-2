From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.skytemple-dtef: 1.1.3 -> 1.1.4
Date: Sat, 12 Jun 2021 18:40:56 +0000
Message-ID: <126649.c860092866@nixpkgs.nixlore.dev>
In-Reply-To: <126649@nixpkgs.nixlore.dev>
References: <126649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126649#issuecomment-860092866
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW `skytemple-rust` could probably be fixed for macos by simply adding 

```
  ++ lib.optionals stdenv.isDarwin [ libiconv ]
```

to the `buildInputs`.
