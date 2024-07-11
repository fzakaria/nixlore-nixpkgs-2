From: "JarvisCraft" <JarvisCraft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openvpn3 won't work with glib:2-2.76 or superior
Date: Thu, 11 Jul 2024 12:02:00 +0000
Message-ID: <235986.c2222749778@nixpkgs.nixlore.dev>
In-Reply-To: <235986@nixpkgs.nixlore.dev>
References: <235986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235986#issuecomment-2222749778
X-GitHub-Login: JarvisCraft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For those looking for the fix: I've created a PR where I update the system to `v22_dev`.
I've just managed to make it work, but there still are some chores and clean ups I would like to do before creating a PR. E.g., I currently used a forked branch of `openvpn3` instead of `patches` and I haven't made the module to write `openvpn3` configs yet, but you already can play with it:
https://github.com/JarvisCraft/nixpkgs/pull/1
