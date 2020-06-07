From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: meld: Crash when closing inner tab
Date: Sun, 07 Jun 2020 14:14:22 +0000
Message-ID: <89707.c640225249@nixpkgs.nixlore.dev>
In-Reply-To: <89707@nixpkgs.nixlore.dev>
References: <89707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89707#issuecomment-640225249
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems to be related with Wayland:
`GDK_BACKEND=x11 meld /tmp/folder1 /tmp/folder2`
is working fine.
