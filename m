From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/thelounge: add ensureUsers option
Date: Sun, 30 Jan 2022 16:04:27 +0000
Message-ID: <156796.c1025174623@nixpkgs.nixlore.dev>
In-Reply-To: <156796@nixpkgs.nixlore.dev>
References: <156796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156796#issuecomment-1025174623
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You brought up the users module - maybe something like the `mutableUsers` option could work?

I was thinking of something like this, yeah.

@aanderse @talyz In your opinions, do I follow the users module's lead and introduce options such as `initialHashedPassword` alongside `hashedPassword`, or do I keep it simple and conditionally use that option based on `mutableUsers`?
