From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dhcpcd: enable sandboxing options
Date: Tue, 08 Oct 2024 10:03:28 +0000
Message-ID: <208780.c2399416379@nixpkgs.nixlore.dev>
In-Reply-To: <208780@nixpkgs.nixlore.dev>
References: <208780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208780#issuecomment-2399416379
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This is still missing said option, as well as a mention of it in the release notes.

Doesn't this line disable sandbox mode?
```
          } // lib.optionalAttrs (cfg.runHook == "") {
```
