From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pam_mount: fix unmounting and add module config options
Date: Tue, 05 Apr 2022 08:52:24 +0000
Message-ID: <167215.c1088441028@nixpkgs.nixlore.dev>
In-Reply-To: <167215@nixpkgs.nixlore.dev>
References: <167215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167215#issuecomment-1088441028
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

And now the `<ofl>` node is also conditional. It and the fake-ofl-script are only added when the fake-ofl-script is needed to kill remaining processes after logout.
