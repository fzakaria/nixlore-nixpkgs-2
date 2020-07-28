From: "loafofpiecrust" <loafofpiecrust@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] farge: init at 1.0.8
Date: Tue, 28 Jul 2020 17:15:24 +0000
Message-ID: <93793.c665166176@nixpkgs.nixlore.dev>
In-Reply-To: <93793@nixpkgs.nixlore.dev>
References: <93793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93793#issuecomment-665166176
X-GitHub-Login: loafofpiecrust
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@laikq Thank you for the feedback! I suspected it wouldn't work on X11 as it does require `colorpicker` there. I've only been using this on Wayland. It seems like `colorpicker` is not already in `nixpkgs`, and I don't have motivation to write that up too. Is that a deal breaker for initial inclusion here?
EDIT: Looks like there's a PR for `colorpicker` at #85259
