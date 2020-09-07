From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blender: wrap in separate derivation, fixes #97250
Date: Mon, 07 Sep 2020 19:15:32 +0000
Message-ID: <97388.c688480472@nixpkgs.nixlore.dev>
In-Reply-To: <97388@nixpkgs.nixlore.dev>
References: <97388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97388#issuecomment-688480472
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Downside of using a wrapper derivation is that you can no longer easily override the unwrapped derivation. Unless a separate top-level attribute is used, like is done with some other packages.
