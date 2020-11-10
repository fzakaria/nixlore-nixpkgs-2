From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pkgsStatic.dbus does not compile with x11Support = true
Date: Tue, 10 Nov 2020 07:56:11 +0000
Message-ID: <103279.c724530344@nixpkgs.nixlore.dev>
In-Reply-To: <103279@nixpkgs.nixlore.dev>
References: <103279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103279#issuecomment-724530344
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is more a symptom of the static X11 build breaking, linking to that elsewhere causes problems.
