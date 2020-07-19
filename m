From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kpt: init at v0.31.0
Date: Sun, 19 Jul 2020 08:53:13 +0000
Message-ID: <93330.r451111918@nixpkgs.nixlore.dev>
In-Reply-To: <93330@nixpkgs.nixlore.dev>
References: <93330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93330#pullrequestreview-451111918
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Build fails because `vendorSha256` is missing. `modSha256` will be removed with the next release. See: https://github.com/NixOS/nixpkgs/pull/89454

Also added some other requested changes.
