From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust/hooks: ensure the build output ends up in the right place
Date: Sun, 26 Dec 2021 10:55:59 +0000
Message-ID: <152197.c1001154856@nixpkgs.nixlore.dev>
In-Reply-To: <152197@nixpkgs.nixlore.dev>
References: <152197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152197#issuecomment-1001154856
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possibly. Maybe we can just set `CARGO_TARGET_DIR` in `preBuild` instead?
