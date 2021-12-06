From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnome files "trash:///" Operation not supported
Date: Mon, 06 Dec 2021 13:27:00 +0000
Message-ID: <140860.c986775209@nixpkgs.nixlore.dev>
In-Reply-To: <140860@nixpkgs.nixlore.dev>
References: <140860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140860#issuecomment-986775209
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well, having it in terminal does not guarantee it is passed to nautilus (depending on how it is launched). See `strings /proc/(pidof nautilus)/environ | grep GIO_EXTRA_MODULES`. You can also try to `pkill nautilus` and then run Nautilus from the terminal, that should pass the environment variables.
