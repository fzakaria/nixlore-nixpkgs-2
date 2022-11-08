From: "squalus" <squalus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: build with `MOZ_REQUIRE_SIGNING = ""`
Date: Tue, 08 Nov 2022 03:49:50 +0000
Message-ID: <199134.r1171397520@nixpkgs.nixlore.dev>
In-Reply-To: <199134@nixpkgs.nixlore.dev>
References: <199134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199134#pullrequestreview-1171397520
X-GitHub-Login: squalus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for the links and references. Indeed, upstream builds with `MOZ_REQUIRE_SIGNING=` https://gitlab.com/librewolf-community/browser/source/-/blob/main/assets/mozconfig.new#L23

From the comments upstream, setting to `0` should work as well.

Please change to `MOZ_REQUIRE_SIGNING = 0;` - better to set it directly to the value it's supposed to be instead of relying on the conversion from the bool.
