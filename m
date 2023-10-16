From: "yunfachi" <yunfachi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yunfaavatar: init at 0.2.0
Date: Mon, 16 Oct 2023 19:51:04 +0000
Message-ID: <255688.c1765169613@nixpkgs.nixlore.dev>
In-Reply-To: <255688@nixpkgs.nixlore.dev>
References: <255688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255688#issuecomment-1765169613
X-GitHub-Login: yunfachi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This isn't going to work when all of your stuff is in `$out/opt`. Why `opt`, anyway?

`opt` contains folders with bash scripts that do not belong in `bin`, but are imported in the main script. in `bin` I create a symbolic link of the main script from `opt`
