From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dbus: should NixOS disable traditional activation?
Date: Sat, 15 Oct 2022 04:08:30 +0000
Message-ID: <195649.c1279652046@nixpkgs.nixlore.dev>
In-Reply-To: <195649@nixpkgs.nixlore.dev>
References: <195649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195649#issuecomment-1279652046
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems it requires all d-bus services to have a systemd service what is not the case even on NixOS. dbus-broker is way better in this regard, it doesn't have code to spawn processes at all and creates transient systemd services for d-bus services without systemd services.
