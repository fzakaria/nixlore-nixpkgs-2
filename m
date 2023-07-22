From: "therishidesai" <therishidesai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: hostapd: possible regression in the NixOS module
Date: Sat, 22 Jul 2023 02:09:02 +0000
Message-ID: <244376.c1646382009@nixpkgs.nixlore.dev>
In-Reply-To: <244376@nixpkgs.nixlore.dev>
References: <244376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244376#issuecomment-1646382009
X-GitHub-Login: therishidesai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah that was it, just tested it locally and adding `AF_PACKET` made it work. I'll throw up a PR to resolve this
