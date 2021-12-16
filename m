From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Need to resolve the issue of WordPress migration/backup/restore/caching plugins not working with services.wordpress nixos option?
Date: Thu, 16 Dec 2021 16:27:05 +0000
Message-ID: <150951.c995976121@nixpkgs.nixlore.dev>
In-Reply-To: <150951@nixpkgs.nixlore.dev>
References: <150951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150951#issuecomment-995976121
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the most correct way is to patch the plugin to write to a writable location. Otherwise I would probably just run a traditional PHP fpm pool that serves a mutable directory.

Also keep in mind that the WordPress module is in a really bad state see #135966
