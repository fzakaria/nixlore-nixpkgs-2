From: "pineapplehunter" <pineapplehunter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] mozc: init at unstable-2024-02-09, fcitx5-mozc: 2.26.4220.102 -> unstable-2024-02-09
Date: Fri, 24 May 2024 12:12:49 +0000
Message-ID: <251706.c2129386033@nixpkgs.nixlore.dev>
In-Reply-To: <251706@nixpkgs.nixlore.dev>
References: <251706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251706#issuecomment-2129386033
X-GitHub-Login: pineapplehunter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, I don't know if this helps, but I tried implementing ibus mozc-ut with separate dictionary derivations #314248.
I don't plan to merge the draft now, and is more of a proof of concept.
I have been helping with updating `ibus-engines.mozc` and I think this may make it simpler to implement both ibus and fcitx5 versions of mozc when there's an update on a dictionary.
