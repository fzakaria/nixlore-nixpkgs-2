From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jemalloc: fix aarch64-darwin build
Date: Mon, 14 Nov 2022 09:28:00 +0000
Message-ID: <193589.c1313365609@nixpkgs.nixlore.dev>
In-Reply-To: <193589@nixpkgs.nixlore.dev>
References: <193589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193589#issuecomment-1313365609
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nit: Commit title should say that it removes the version lock and message should explain that doing so fixes aarch64-darwin.

Also, have we patched out jemalloc out of other packages because of this issue? We should remove those (though not necessarily in this PR).
