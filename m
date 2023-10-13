From: "purcell" <purcell@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] harlequin: init at v1.0.1
Date: Fri, 13 Oct 2023 15:30:52 +0000
Message-ID: <256516.c1761710275@nixpkgs.nixlore.dev>
In-Reply-To: <256516@nixpkgs.nixlore.dev>
References: <256516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256516#issuecomment-1761710275
X-GitHub-Login: purcell
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Weird. I'm guessing the failure now is because for some reason `poetry2nix` doesn't work within the `pkgs/by-name` check. The attribute builds just fine for me.
