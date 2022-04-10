From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nifi: init at 1.16.0
Date: Sun, 10 Apr 2022 11:52:34 +0000
Message-ID: <143878.c1094254866@nixpkgs.nixlore.dev>
In-Reply-To: <143878@nixpkgs.nixlore.dev>
References: <143878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143878#issuecomment-1094254866
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How long? I thought we could tweak the timeout if needed.

Initial startup takes more than 10-12 minutes. Added  option `meta.timeout = 18000` - test terminates with error:
```
Exception: action timed out after 900 seconds
```
