From: "Rosuavio" <Rosuavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mako: Connect dbus service to systemd service
Date: Fri, 16 Sep 2022 05:05:25 +0000
Message-ID: <191448.c1248922822@nixpkgs.nixlore.dev>
In-Reply-To: <191448@nixpkgs.nixlore.dev>
References: <191448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191448#issuecomment-1248922822
X-GitHub-Login: Rosuavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe, patching the dbus service does not make much sense if we don't also build the systemd service file, I am going to see why that does not end up in the derivation. They are meant to be used together. One way or the other I think I am trying to make this build/output like dunst.
