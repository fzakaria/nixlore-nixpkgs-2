From: "dsommers" <dsommers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: openvpn3 won't work with glib:2-2.76 or superior
Date: Thu, 04 Jan 2024 07:58:32 +0000
Message-ID: <235986.c1876666842@nixpkgs.nixlore.dev>
In-Reply-To: <235986@nixpkgs.nixlore.dev>
References: <235986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235986#issuecomment-1876666842
X-GitHub-Login: dsommers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is work in the pipe to fix the glib2 related issues .... See this comment for more details: https://github.com/OpenVPN/openvpn3-linux/issues/171#issuecomment-1858487477

The instructions in that comment is to be used on top of an existing installed version; for the time being it only replaces the first binaries failing with glib2-2.76 - but everything will be migrated to the new D-Bus implementation layer ([GDBus++](https://codeberg.org/OpenVPN/gdbuspp/)) - when that milestone is reached, the `v22_dev` release will happen.
