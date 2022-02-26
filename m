From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nextcloud-client: xdg-mime call doesn't work under certain circumstances
Date: Sat, 26 Feb 2022 18:06:40 +0000
Message-ID: <161901.c1052397181@nixpkgs.nixlore.dev>
In-Reply-To: <161901@nixpkgs.nixlore.dev>
References: <161901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/161901#issuecomment-1052397181
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've just played with it and weirdly enough, when I enable `services.nextcloud-client` in home-manager then launch home-manager manually from the program launcher (or terminal), the folder button takes me to firefox. But when disabling the systemd services and just launching it manually from program launcher/terminal, it opens it correctly in nemo.
