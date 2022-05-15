From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dbus: support dbus-broker
Date: Sun, 15 May 2022 10:56:36 +0000
Message-ID: <122547.c1126908318@nixpkgs.nixlore.dev>
In-Reply-To: <122547@nixpkgs.nixlore.dev>
References: <122547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122547#issuecomment-1126908318
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even if I explicitly add `X-ReloadIfChanged` to the service config of both (`dbus` and `dbus-broker` service files) it is still restartet..

cc @flokli might know what is happening here?
