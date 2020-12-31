From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: services.xserver doesn't support multiple GPU setups
Date: Thu, 31 Dec 2020 13:20:10 +0000
Message-ID: <108018.c752956817@nixpkgs.nixlore.dev>
In-Reply-To: <108018@nixpkgs.nixlore.dev>
References: <108018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108018#issuecomment-752956817
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe in this scenario the user supplying their own completely custom `xorg.conf` is the best option. I believe that can be achieved with
```
services.xserver.config = lib.mkForce ''
# xorg.conf custom contents
'';
```
