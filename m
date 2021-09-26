From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wg-quick doesn't work with systemd-resolved
Date: Sun, 26 Sep 2021 11:10:26 +0000
Message-ID: <139526.c927286405@nixpkgs.nixlore.dev>
In-Reply-To: <139526@nixpkgs.nixlore.dev>
References: <139526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139526#issuecomment-927286405
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since `wg-quick` itself uses `resolvconf` and has problems with systemd-resolved, this doesn't seem like a NixOS bug to me.
