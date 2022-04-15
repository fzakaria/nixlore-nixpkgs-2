From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/create_ap: add module
Date: Fri, 15 Apr 2022 15:13:22 +0000
Message-ID: <168510.c1100167928@nixpkgs.nixlore.dev>
In-Reply-To: <168510@nixpkgs.nixlore.dev>
References: <168510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168510#issuecomment-1100167928
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`create_ap --config test.conf` works well for creating a access point, unfortunately it doesn't work inside the systemd service. In there, it couldn't find the wireless network device.
I'm using the upstream systemd unit and overwrite the ExecStart section. Maybe it is missing some important environment settings which are needed on NixOS?
