From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy.sh: use dynamic user + add defaults
Date: Wed, 31 May 2023 01:15:17 +0000
Message-ID: <234811.c1569350328@nixpkgs.nixlore.dev>
In-Reply-To: <234811@nixpkgs.nixlore.dev>
References: <234811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234811#issuecomment-1569350328
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@JulienMalka the test is failing on
```
ile "/nix/store/pvlfvg0zm1v19qgjvadvzm7h9hm3jzs5-nixos-test-driver-1.1/lib/python3.10/site-packages/test_driver/machine.py", line 706, in wait_for_open_port
```
I don't think there is anything wrong with this PR though. I've just deployed it to make sure it worked well.
Are you comfortable if we merge or do you want to try something ?
