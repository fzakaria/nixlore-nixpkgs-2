From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/27] swift: split build & Darwin support.
Date: Mon, 12 Sep 2022 18:45:24 +0000
Message-ID: <189977.c1244150374@nixpkgs.nixlore.dev>
In-Reply-To: <189977@nixpkgs.nixlore.dev>
References: <189977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189977#issuecomment-1244150374
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You're not actually using the new swift UI in that case. You need to add `--vo=libmpv` and then it works beautifully.

Building with `"--disable-macos-cocoa-cb"` makes it use libmpv by default but I'm not sure that's the best way of achieving that.
