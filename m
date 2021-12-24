From: "berbiche" <berbiche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: User dbus service symlinked to nonexistent file
Date: Fri, 24 Dec 2021 18:27:38 +0000
Message-ID: <151974.c1000913142@nixpkgs.nixlore.dev>
In-Reply-To: <151974@nixpkgs.nixlore.dev>
References: <151974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151974#issuecomment-1000913142
X-GitHub-Login: berbiche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@harrisonthorne if you remove the dbus service in `~/.config/systemd/user` and rerun the NixOS/HM activation script, is the file still created?
