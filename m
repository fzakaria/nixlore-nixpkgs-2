From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtensions.gsconnect: fix installed tests
Date: Tue, 01 Dec 2020 07:34:08 +0000
Message-ID: <105272.c736282398@nixpkgs.nixlore.dev>
In-Reply-To: <105272@nixpkgs.nixlore.dev>
References: <105272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105272#issuecomment-736282398
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, we should probably do that. I guess the daemon inherits the `GIO_EXTRA_MODULES` variable from the [D-Bus activation environment](https://dbus.freedesktop.org/doc/dbus-specification.html#bus-messages-update-activation-environment).
