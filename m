From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pgloader: Use OpenSSL 1.0.2 (incompatible with OpenSSL 1.1)
Date: Wed, 17 Jun 2020 10:29:43 +0000
Message-ID: <89533.c645292293@nixpkgs.nixlore.dev>
In-Reply-To: <89533@nixpkgs.nixlore.dev>
References: <89533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89533#issuecomment-645292293
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey. OpenSSL 1.0.2 is marked as vulnerable:
```
Known issues:
 - Support for OpenSSL 1.0.2 ended with 2019.
```
Honestly, I believe this issue should raised with upstream. I don't think depending on an unsupported OpenSSL is a good idea :worried:
