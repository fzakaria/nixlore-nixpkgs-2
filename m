From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `syncthing-init` broke suddenly because failure to connect to 127.0.0.1:8483
Date: Fri, 19 May 2023 12:23:28 +0000
Message-ID: <232679.c1554495183@nixpkgs.nixlore.dev>
In-Reply-To: <232679@nixpkgs.nixlore.dev>
References: <232679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232679#issuecomment-1554495183
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm a bit confused - what's the point of setting `user`, `group`, `dataDir` and `configDir` (in fact, what's the point of using the NixOS module at all) if you're not using the systemd service nor the declarative configuration? Just to get syncthing in PATH and open the firewall? EDIT: and the upstream systemd units, i guess

I thought it was creating a user systemd service, but you are right by reading the code, it is not the case. I think it must be some mixup with Home-Manager.
