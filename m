From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] weechat: 3.3 -> 3.4.1
Date: Thu, 17 Feb 2022 11:07:14 +0000
Message-ID: <157417.c1042834503@nixpkgs.nixlore.dev>
In-Reply-To: <157417@nixpkgs.nixlore.dev>
References: <157417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157417#issuecomment-1042834503
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my overlay, I just went ahead, and disabled the documentation:

```nix
cmakeFlags = old.cmakeFlags ++ [ "-DENABLE_DOC=OFF" ];
```
