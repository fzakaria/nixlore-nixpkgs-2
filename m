From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please remove the game assets from Wargus
Date: Thu, 29 Dec 2022 20:37:41 +0000
Message-ID: <208078.c1367574071@nixpkgs.nixlore.dev>
In-Reply-To: <208078@nixpkgs.nixlore.dev>
References: <208078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208078#issuecomment-1367574071
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wargus compiles in the path it will read game data from. In the current packaging this is a path in the store which makes install on first run not possible.
```
terminate called after throwing an instance of 'std::filesystem::__cxx11::filesystem_error'
  what():  filesystem error: cannot copy: Permission denied [/nix/store/hm53l9mx48j261k2c1psq0d4b2ygrqdr-wargus-3.3.1/share/games/stratagus/wargus/campaigns] [/home/<user>/.stratagus/data.Wargus/campaigns]
[1]    279020 IOT instruction (core dumped)  ../local-nixpkgs/result/bin/wargus
```
