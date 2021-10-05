From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [21.05] mautrix-telegram: fix eval
Date: Tue, 05 Oct 2021 18:10:43 +0000
Message-ID: <140656.c934646782@nixpkgs.nixlore.dev>
In-Reply-To: <140656@nixpkgs.nixlore.dev>
References: <140656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140656#issuecomment-934646782
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `with` is at the top. When I run `nix-build -A mautrix-telegram` on this branch, I get `/nix/store/qzffll762xjnxiza8g5sbgap8qlf80pq-python3.8-mautrix-telegram-0.10.1`.
