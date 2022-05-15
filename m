From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: support dbus-broker
Date: Sun, 15 May 2022 01:51:27 +0000
Message-ID: <122547.c1126840801@nixpkgs.nixlore.dev>
In-Reply-To: <122547@nixpkgs.nixlore.dev>
References: <122547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122547#issuecomment-1126840801
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

while updating my system with this, it stopped `dbus-broker.service` which broke a whole bunch of things. i think even though `dbus.service` is set to be reloaded instead of restarted, `dbus-broker.service` is not (even though it's aliased to `dbus.service`)
