From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `systemd.user.<unit-type>.<name>.wantedBy` suggests to use `multi-user.target`
Date: Sat, 31 Dec 2022 11:30:27 +0000
Message-ID: <143811.c1368203604@nixpkgs.nixlore.dev>
In-Reply-To: <143811@nixpkgs.nixlore.dev>
References: <143811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143811#issuecomment-1368203604
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yes, thats indeed a good start, though I'd love if the docs wouldn't be shared between user and system services and the option would only discuss the relevant target.

Could you open a new issue for this? I'm going to close this one as the initial problem is fixed now.

(FWIW I think it's fine to have the docs shared; system and user units have more in common than they have differences)
