From: "michaelCTS" <michaelCTS@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Init: chromium darwin
Date: Wed, 19 Jul 2023 07:17:41 +0000
Message-ID: <244152.c1641549399@nixpkgs.nixlore.dev>
In-Reply-To: <244152@nixpkgs.nixlore.dev>
References: <244152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244152#issuecomment-1641549399
X-GitHub-Login: michaelCTS
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amjoseph-nixpkgs there doesn't seem to be an existing chromium-bin. There wouldn't be a need for `if stdenv.hostPlatform.isDarwin then chromium-bin else ...` in `all-packages.nix`, correct?
