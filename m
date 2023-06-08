From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/adguardhome: Add `allowDHCP` option
Date: Thu, 08 Jun 2023 09:53:37 +0000
Message-ID: <209068.c1582248179@nixpkgs.nixlore.dev>
In-Reply-To: <209068@nixpkgs.nixlore.dev>
References: <209068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209068#issuecomment-1582248179
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, I don't see any blockers except the lack of feedback.

Regarding the open ports: I am hesitant to add an option for this, as you'll generally be sure to run a DHCP server only on specific interfaces. 

Maybe a small note in the option documentation would be useful then?
