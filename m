From: "soupglasses" <soupglasses@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris: overwatch 2 - Nvidia X Error: Overflow with BadValue (MIT-SHM).
Date: Sat, 29 Oct 2022 15:04:20 +0000
Message-ID: <195126.c1295863848@nixpkgs.nixlore.dev>
In-Reply-To: <195126@nixpkgs.nixlore.dev>
References: <195126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195126#issuecomment-1295863848
X-GitHub-Login: soupglasses
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah this looks pretty much like my WIP patch. And working with upstream `wine-tkg` I have also now solved the `shell32.dll.SHGetDesktopFolder` which came from a faulty `fshack` patch not reading the sandbox correctly (or at least that is my understanding from it, see https://github.com/Frogging-Family/wine-tkg-git/issues/874#issuecomment-1279958668 for a better explanation).
