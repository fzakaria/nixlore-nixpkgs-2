From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gleam: add update script
Date: Fri, 04 Aug 2023 02:04:17 +0000
Message-ID: <246998.c1664869267@nixpkgs.nixlore.dev>
In-Reply-To: <246998@nixpkgs.nixlore.dev>
References: <246998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246998#issuecomment-1664869267
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

most definitely, just adding the following line would be easier
```
  passthru.updateScript = nix-update-script { };
```
let me know if this comment is too vague.
