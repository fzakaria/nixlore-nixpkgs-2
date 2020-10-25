From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pantheon: disable gnome ssh agent when gpg-agent is used for SSH
Date: Sun, 25 Oct 2020 01:19:05 +0000
Message-ID: <101616.c716078366@nixpkgs.nixlore.dev>
In-Reply-To: <101616@nixpkgs.nixlore.dev>
References: <101616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101616#issuecomment-716078366
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it make sense to teach the Pantheon NixOS module to delete this file if ssh support is enabled in the gpg agent?

I believe there is an environment variable that GNOME Session accepts to just "not do this"
