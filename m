From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: Fix GApps wrapping
Date: Tue, 29 Nov 2022 16:11:32 +0000
Message-ID: <203534.c1330890440@nixpkgs.nixlore.dev>
In-Reply-To: <203534@nixpkgs.nixlore.dev>
References: <203534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203534#issuecomment-1330890440
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, your change seems to be correct after comparing with some other packages that also add this in the `preFixup` phase. The test failure must be unrelated then. Thanks!
