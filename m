From: "Stzx" <Stzx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udisks2: fix conf file loading warnings
Date: Mon, 24 Jul 2023 02:52:36 +0000
Message-ID: <244969.c1647120744@nixpkgs.nixlore.dev>
In-Reply-To: <244969@nixpkgs.nixlore.dev>
References: <244969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244969#issuecomment-1647120744
X-GitHub-Login: Stzx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ideally we should passthru `libblockdev` from `udisks2` to avoid potential version mismatch in case a custom `udisks2` package is in use.

I haven't looked into how to implement this, getting it directly from the `buildInputs` list?
