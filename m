From: "laMudri" <laMudri@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmusfm: 2018-10-11 -> 2020-07-23
Date: Mon, 27 Jul 2020 22:04:44 +0000
Message-ID: <93974.c664661835@nixpkgs.nixlore.dev>
In-Reply-To: <93974@nixpkgs.nixlore.dev>
References: <93974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93974#issuecomment-664661835
X-GitHub-Login: laMudri
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe it's worth clarifying: when built against curl 7.71.0, cmusfm is broken. Against any other reasonable version is fine, whether or not the changes here are applied. nixpkgs has moved to curl 7.71.1, so you wouldn't expect any actual difference from these changes except if someone manually set the curl version to 7.71.0.
