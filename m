From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gleam: 0.30.1 -> 0.30.2
Date: Fri, 21 Jul 2023 09:50:00 +0000
Message-ID: <244636.c1645315639@nixpkgs.nixlore.dev>
In-Reply-To: <244636@nixpkgs.nixlore.dev>
References: <244636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244636#issuecomment-1645315639
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!
pro tip, if you want updates to this package to be done automatically, you can add
```
passthru.updateScript = nix-update-script { };
```
