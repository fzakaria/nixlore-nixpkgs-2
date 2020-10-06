From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Show NixOS short version in KDE info app
Date: Tue, 06 Oct 2020 06:04:24 +0000
Message-ID: <99677.c704049110@nixpkgs.nixlore.dev>
In-Reply-To: <99677@nixpkgs.nixlore.dev>
References: <99677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99677#issuecomment-704049110
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it would be nicer if this used `PRETTY_NAME` and then `VERSION` like @est31 suggests. (those come from /etc/os-release). Though, I think this will require a change upstream
