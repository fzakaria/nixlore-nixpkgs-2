From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot connect to Docker host when firewall enabled
Date: Wed, 27 Jul 2022 14:58:41 +0000
Message-ID: <141377.c1196871907@nixpkgs.nixlore.dev>
In-Reply-To: <141377@nixpkgs.nixlore.dev>
References: <141377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141377#issuecomment-1196871907
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It indeed has been resolved! (with `networking.firewall.trustedInterfaces = [ "docker0" ];`)

Thanks for the reminder :+1:
