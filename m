From: "djacu" <djacu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] python3Packages.testbook: init at 0.4.2
Date: Thu, 27 Oct 2022 20:02:48 +0000
Message-ID: <197551.c1294004001@nixpkgs.nixlore.dev>
In-Reply-To: <197551@nixpkgs.nixlore.dev>
References: <197551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197551#issuecomment-1294004001
X-GitHub-Login: djacu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wasn't able to do a batch commit from the review so I formatted with `nixpkgs-fmt` and pushed a new commit. Also switched to using `pytestCheckHook` and `pythonImportsCheck`. Both work fine in a `nix-shell`.
