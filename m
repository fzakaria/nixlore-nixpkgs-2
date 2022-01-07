From: "nezumi1503" <nezumi1503@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: x2goserver does not function: missing dependency?
Date: Fri, 07 Jan 2022 08:19:04 +0000
Message-ID: <104266.c1007220221@nixpkgs.nixlore.dev>
In-Reply-To: <104266@nixpkgs.nixlore.dev>
References: <104266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104266#issuecomment-1007220221
X-GitHub-Login: nezumi1503
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK, now I get that x2goserver has to be installed as a service. [The wiki article on remote desktops](https://nixos.wiki/wiki/Remote_Desktop) needs un update:
put
 `services.x2goserver.enable = true;
`
into configuration.nix.
