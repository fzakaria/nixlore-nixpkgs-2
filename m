From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] packages-config: refactor and simplification
Date: Sun, 21 Feb 2021 23:04:33 +0000
Message-ID: <113713.c782944960@nixpkgs.nixlore.dev>
In-Reply-To: <113713@nixpkgs.nixlore.dev>
References: <113713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113713#issuecomment-782944960
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't understand why this is needed at all.

Cant we just say: `import any package from pkgs/`

There is the thing that Nix don't know about packages. Would it help to add such a concept?

And even when there are good reasons why that don't work, we have all packages collected in `pkgs/top-level/all-packages.nix`, why do we have to list them here a second time?

It all feels like bad design. More complicated than needed, which causes errors like this over and over again.

Do you mind explaining it shortly for my understanding?
