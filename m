From: "aciceri" <aciceri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cntb: init at 1.4.6
Date: Mon, 18 Sep 2023 15:14:54 +0000
Message-ID: <255854.c1723675342@nixpkgs.nixlore.dev>
In-Reply-To: <255854@nixpkgs.nixlore.dev>
References: <255854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255854#issuecomment-1723675342
X-GitHub-Login: aciceri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@AndersonTorres there was written "all checks are passed" but apparently it was because some of them (which were failing) were "neutral" (why?)

Anyway fixed (I hope), I was experimenting with a fork and when I came back to the upstream source I restored only the `hash` but not the `rev` attribute. So it was even working on my computer!

Also, do you prefer if I avoid using `rec`? Usually I prefer using `let` but I `rec` seems to be widely used on `nix`
