From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: networkmanager pulls in gtk3+ by default, can't seem to disable it either
Date: Sat, 15 Oct 2022 00:17:10 +0000
Message-ID: <196067.c1279607689@nixpkgs.nixlore.dev>
In-Reply-To: <196067@nixpkgs.nixlore.dev>
References: <196067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196067#issuecomment-1279607689
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NetworkManager contains some VPN-specific code in the project itself. I talked with the developers about moving it into the plug-ins few years back and they said they would be fine with it but I have not had time to work on it yet (and probably will not in foreseeable future).
