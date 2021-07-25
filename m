From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Sun, 25 Jul 2021 08:20:38 +0000
Message-ID: <130380.c886165583@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-886165583
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like elementary OS patched `touchegg.conf` to avoid some gesture conflicts (I guess): https://github.com/elementary/os-patches/commit/ada4e726540a2bb57b606c98e2531cfaaea57211 

Update: Resolved. You may delete `~/.config/touchegg` if you are testing Pantheon 6 upgrade and experiencing with the gesture conflict issue.
