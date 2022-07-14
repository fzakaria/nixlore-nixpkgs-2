From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dialect: init at 2.0.1
Date: Thu, 14 Jul 2022 18:29:25 +0000
Message-ID: <181424.c1184768394@nixpkgs.nixlore.dev>
In-Reply-To: <181424@nixpkgs.nixlore.dev>
References: <181424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181424#issuecomment-1184768394
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to run the binary, I get the following error:
```
Traceback (most recent call last):
  File "/nix/store/5nc00k69nbnn0qzpfszszsfy711rm1z0-dialect-2.0.0/share/dialect/dialect/main.py", line 54, in do_activate
    self.window = DialectWindow(
  File "/nix/store/5nc00k69nbnn0qzpfszszsfy711rm1z0-dialect-2.0.0/share/dialect/dialect/window.py", line 124, in __init__
    bus = self.player.get_bus()
AttributeError: 'NoneType' object has no attribute 'get_bus'
```
Am I doing something wrong?
