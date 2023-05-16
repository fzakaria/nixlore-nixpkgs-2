From: "reedrw" <reedrw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: Remove algorithms that do MAC-then-encrypt
Date: Tue, 16 May 2023 22:35:05 +0000
Message-ID: <231165.c1550445329@nixpkgs.nixlore.dev>
In-Reply-To: <231165@nixpkgs.nixlore.dev>
References: <231165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231165#issuecomment-1550445329
X-GitHub-Login: reedrw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> does this need a changelog entry ? ie., are there some subtle implications (I can't think of any but still).

It breaks the "Run script over SSH" action in the iOS Shortcuts app, which I use quite frequently. I ended up needing to add the removed algorithms back in my config. So I think there should be a changelog entry.
