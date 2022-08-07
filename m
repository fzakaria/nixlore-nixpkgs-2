From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zrythm: crashes on startup
Date: Sun, 07 Aug 2022 10:32:16 +0000
Message-ID: <184839.c1207377666@nixpkgs.nixlore.dev>
In-Reply-To: <184839@nixpkgs.nixlore.dev>
References: <184839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184839#issuecomment-1207377666
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some helpful comments from @alex-tee:

it looks for the icons via gtk
i think it looks in the standard xdg paths
not sure how it's configured in nixos
in guix you have to specify the dependency in a specific way
because it doesn't get detected as a dependent lib
you have to make sure it's available at runtime even though it's not used at build time
guix ignores those dependencies unless you specify some flag on them to make sure they get carried forward in the runtime paths
