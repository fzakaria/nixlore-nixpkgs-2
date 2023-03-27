From: "lillycham" <lillycham@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: emacsMacport: build fails on aarch64-darwin
Date: Mon, 27 Mar 2023 13:24:22 +0000
Message-ID: <127902.c1485086432@nixpkgs.nixlore.dev>
In-Reply-To: <127902@nixpkgs.nixlore.dev>
References: <127902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127902#issuecomment-1485086432
X-GitHub-Login: lillycham
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@tnytown nice writeup!
It doesn't seem to specifically be the menu bar that is the issue but rather anything that is invoked via a native dialog prompt; the file picker consistently causes segfaults, right click menus have the same issue, etc.
