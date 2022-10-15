From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanager pulls in gtk3+ by default, can't seem to disable it either
Date: Sat, 15 Oct 2022 00:53:24 +0000
Message-ID: <196067.c1279617326@nixpkgs.nixlore.dev>
In-Reply-To: <196067@nixpkgs.nixlore.dev>
References: <196067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196067#issuecomment-1279617326
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, since we do not have FHS, we need to patch it: https://github.com/NixOS/nixpkgs/blob/0ece45b46807ff01ab6dab634fcc7b49d6c73ac1/pkgs/tools/networking/networkmanager/default.nix#L118-L123
