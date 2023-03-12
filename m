From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add phpExtensions{ssh2,msgpack}
Date: Sun, 12 Mar 2023 18:34:46 +0000
Message-ID: <220814.c1465269056@nixpkgs.nixlore.dev>
In-Reply-To: <220814@nixpkgs.nixlore.dev>
References: <220814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220814#issuecomment-1465269056
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One of my only straight up opinions here is related to the choice of the commit message prefix for the commit where you add yourself to the maintainer list:
```
lib/licenses: add ostrolucky
```

Other than that we just have to let the eval run

@ofborg build php81.extensions.ssh2 php81.extensions.msgpack php82.extensions.ssh2 php82.extensions.msgpack
