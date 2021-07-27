From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] android-tools: use system fmt
Date: Tue, 27 Jul 2021 14:59:51 +0000
Message-ID: <131691.r716033011@nixpkgs.nixlore.dev>
In-Reply-To: <131691@nixpkgs.nixlore.dev>
References: <131691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131691#pullrequestreview-716033011
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Not sure if avoiding a small(?), vendored dependency is really worth it but I guess it makes sense. I'd use `fetchpatch` to revert https://github.com/nmeum/android-tools/commit/21061c1dfb006c22304053c1f6f9e48ae4cbe25a though as that seems much better than having to add a custom patch to Nixpkgs (I avoid that whenever possible).

Edit: And the upstream links for the record:
- Issue: https://github.com/nmeum/android-tools/issues/44
- PR: https://github.com/nmeum/android-tools/pull/46
