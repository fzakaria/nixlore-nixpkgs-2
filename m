From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-show-asm: init at 0.1.24
Date: Mon, 17 Oct 2022 14:09:42 +0000
Message-ID: <196390.c1280923952@nixpkgs.nixlore.dev>
In-Reply-To: <196390@nixpkgs.nixlore.dev>
References: <196390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196390#issuecomment-1280923952
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looks like darwin build is failing due to vendored libgit2
maybe try adding libgit2 to `buildInputs`
