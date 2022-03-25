From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] desktopToDarwinBundle: Patch Exec field codes
Date: Fri, 25 Mar 2022 12:27:09 +0000
Message-ID: <165112.c1078981716@nixpkgs.nixlore.dev>
In-Reply-To: <165112@nixpkgs.nixlore.dev>
References: <165112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165112#issuecomment-1078981716
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a grep of nixpkgs to see if there were any apps that depend on `%c`, `%i`, or `%k` and found that KMPlayer depends on both `%c` and `%i`. I have no idea whether it actually works on Darwin. It’s possible upstream packages are shipping desktop files that depend on these flags, but I don’t know of a good way to find that out (maybe someone with a desktop NixOS install could grep the store?).
