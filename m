From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] meson: 0.60.3 -> 0.61.2
Date: Thu, 13 Jan 2022 02:56:39 +0000
Message-ID: <154833.c1011722540@nixpkgs.nixlore.dev>
In-Reply-To: <154833@nixpkgs.nixlore.dev>
References: <154833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154833#issuecomment-1011722540
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~~Bumping meson to 0.61.0 will break most Pantheon packages without proper patching (mostly fails with "Function does not take positional arguments").~~ I opened #154837 (merged).

EDIT: Not trying to block this, but I am not sure if GNOME is also ready for this: #162938 #160128 #160126 #160283 #161241, though it should be quite trivial to fix similar issues.
