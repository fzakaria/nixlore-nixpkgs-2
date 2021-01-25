From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "webkitgtk: enable WPE_RENDERER"
Date: Mon, 25 Jan 2021 17:24:39 +0000
Message-ID: <110738.c766977532@nixpkgs.nixlore.dev>
In-Reply-To: <110738@nixpkgs.nixlore.dev>
References: <110738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110738#issuecomment-766977532
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think that's possible. That message appears to be part of evaluation `citrix-workspace`, which is maybe being rebuild because of webkitgtk changing. Actually, rebuilding webkitgtk is a huge chore... Involving several hours so I don't recommend using nix review on this PR
