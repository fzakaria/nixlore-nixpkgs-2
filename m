From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librewolf: move out of firefox directory
Date: Wed, 16 Mar 2022 17:56:01 +0000
Message-ID: <160980.c1069398539@nixpkgs.nixlore.dev>
In-Reply-To: <160980@nixpkgs.nixlore.dev>
References: <160980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160980#issuecomment-1069398539
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you import `common` like thunderbird is doing it instead of reworking top-level?

https://github.com/NixOS/nixpkgs/blob/ed32ed96331c213ebc2a0c579008f96efc89dcc9/pkgs/applications/networking/mailreaders/thunderbird/packages.nix#L3-L8
