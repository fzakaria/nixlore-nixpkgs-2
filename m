From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syncthing: 1.20.2 -> 1.20.3
Date: Tue, 05 Jul 2022 09:29:25 +0000
Message-ID: <180206.c1174837331@nixpkgs.nixlore.dev>
In-Reply-To: <180206@nixpkgs.nixlore.dev>
References: <180206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180206#issuecomment-1174837331
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 1 package marked as broken and skipped:
>
>    syncthing-cli

Ah, that's probably because aliases are disabled by nixpkgs-review? (Seems like a bad way to handle aliases though.) Because `syncthing-cli` is an alias to `syncthing` and it works fine.
