From: "stephen-huan" <stephen-huan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] mozc: init at unstable-2024-02-09, fcitx5-mozc: 2.26.4220.102 -> unstable-2024-02-09
Date: Thu, 12 Sep 2024 00:37:17 +0000
Message-ID: <251706.c2345030350@nixpkgs.nixlore.dev>
In-Reply-To: <251706@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706#issuecomment-2345030350
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The split into `mozcdic-ut`, `mozc`, `mozc-ut` sounds good. https://github.com/NixOS/nixpkgs/pull/314248 is actually more fine-grain than that (it further splits `mozcdic-ut` into its requisite dictionaries, but this is mostly for ease of auto-update). I'm not sure whether it will be merged soon though, it's still marked as draft.
