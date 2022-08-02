From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] faiss: init at 1.7.2
Date: Tue, 02 Aug 2022 13:41:16 +0000
Message-ID: <168197.c1202591343@nixpkgs.nixlore.dev>
In-Reply-To: <168197@nixpkgs.nixlore.dev>
References: <168197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168197#issuecomment-1202591343
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No major changes in the last force-push, just:

- rebased on master,
- renamed tests.

I checked `nix-build -A python3Packages.faiss.tests` and `nix build .#faiss`

This may be squashed-n-merged now
