From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lvm2-activation-generator: fix warnings on activation
Date: Sun, 15 Nov 2020 16:48:09 +0000
Message-ID: <103876.c727600080@nixpkgs.nixlore.dev>
In-Reply-To: <103876@nixpkgs.nixlore.dev>
References: <103876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103876#issuecomment-727600080
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`.text` appends if it gets assigned multiple times, right?

If so, is lvm actually happy with this with any of the other options in there?
