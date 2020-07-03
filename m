From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] qemu-vm: Fix useBootLoader, remove `/boot` read-only restriction
Date: Fri, 03 Jul 2020 18:57:25 +0000
Message-ID: <92122.r442535479@nixpkgs.nixlore.dev>
In-Reply-To: <92122@nixpkgs.nixlore.dev>
References: <92122@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92122#pullrequestreview-442535479
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you add a test that verifies useBootLoader?  This both keeps it from breaking again and also really helps other folks working in here to make changes with confidence that they're not breaking stuff.
