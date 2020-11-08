From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keepassxc: Enable networking by default
Date: Sun, 08 Nov 2020 21:58:42 +0000
Message-ID: <103146.c723671823@nixpkgs.nixlore.dev>
In-Reply-To: <103146@nixpkgs.nixlore.dev>
References: <103146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103146#issuecomment-723671823
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After browsing the code I could find two other network features that are enabled or depend on the flag being set: update checking and [have i been pwned](https://haveibeenpwned.com/) integration. I've manually enabled this for quite a while and find the favicon fetching very convenient. I'm not sure exactly what possible attack you're imagining, but I would guess other KeePassXC features would be better targets - the browser integration, for instance. In any case, if you're worried you can just opt not to use it - favicon fetching doesn't happen automatically when this flag is set to true. Like I wrote in the original post, upstream builds with this enabled and other distros do too; that should indicate that they don't find this particularly dangerous.
