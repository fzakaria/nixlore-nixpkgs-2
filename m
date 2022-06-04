From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/test-driver: Typecheck TestScript
Date: Sat, 04 Jun 2022 03:28:38 +0000
Message-ID: <171280.c1146515356@nixpkgs.nixlore.dev>
In-Reply-To: <171280@nixpkgs.nixlore.dev>
References: <171280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171280#issuecomment-1146515356
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ofborg test pantheon

(This fails for me in https://github.com/NixOS/nixpkgs/pull/176179#issuecomment-1146512398 and this is a channel blocker ~~so I am finding the related PR~~)

So we probably want to fix

```
testScriptWithTypes:54: error: Argument 1 to "send_chars" of "Machine" has incompatible type "str"; expected "List[str]"
```
