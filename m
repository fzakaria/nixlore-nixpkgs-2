From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mousai: 0.4.2 -> 0.5.2
Date: Sun, 10 Oct 2021 23:31:45 +0000
Message-ID: <134155.c939572940@nixpkgs.nixlore.dev>
In-Reply-To: <134155@nixpkgs.nixlore.dev>
References: <134155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134155#issuecomment-939572940
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess we could do something using `makeDBusConf` but probably not if it requires systemd service. Though thinking about it, the service files might be just for D-Bus activation and it might be possible to run the portal service manually under `dbus-run-session`. Or maybe we should add an option to skip integration tests at check time upstream and rely on [installed tests](https://github.com/NixOS/nixpkgs/issues/34987).
