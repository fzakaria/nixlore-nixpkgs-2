From: "wez" <wez@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: wezterm
Date: Sat, 18 Feb 2023 13:39:53 +0000
Message-ID: <216394.c1435671642@nixpkgs.nixlore.dev>
In-Reply-To: <216394@nixpkgs.nixlore.dev>
References: <216394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216394#issuecomment-1435671642
X-GitHub-Login: wez
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixed in https://github.com/wez/wezterm/commit/36519f0d90e1875fb4b3f11f6cbf94c7d716ef78
To resolve, either:
* Use Rust 1.66 or earlier
* Update to a newer wezterm revision. wezterm hasn't yet published a release with this commit.
