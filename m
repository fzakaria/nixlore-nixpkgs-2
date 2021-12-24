From: "muni-corn" <muni-corn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: User dbus service symlinked to nonexistent file
Date: Fri, 24 Dec 2021 21:59:41 +0000
Message-ID: <151974.c1000938068@nixpkgs.nixlore.dev>
In-Reply-To: <151974@nixpkgs.nixlore.dev>
References: <151974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151974#issuecomment-1000938068
X-GitHub-Login: muni-corn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm guessing this was an error on my part because even after rollbacks, the issue persisted. Something like `systemctl --user enable dbus.service`probably caused the issue. I'll close this guessing it's not a bug with nixpkgs :)
