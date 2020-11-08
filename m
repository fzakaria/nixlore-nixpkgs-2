From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bear: 2.4.2 -> 3.0.1
Date: Sun, 08 Nov 2020 00:48:57 +0000
Message-ID: <103092.c723514968@nixpkgs.nixlore.dev>
In-Reply-To: <103092@nixpkgs.nixlore.dev>
References: <103092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103092#issuecomment-723514968
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Where are you building this? Is your Sandbox on? It builds fine for me on NixOS. 

@doronbehar Oh, didn't catch that platforms = unix. Brew has the older v2.4.4 though which is still python-based. Maybe we should keep that around for Darwin users as the linker is failing to find some symbols for v3 on Darwin.
