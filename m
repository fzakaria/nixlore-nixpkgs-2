From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Polari does not work
Date: Wed, 08 Dec 2021 20:13:25 +0000
Message-ID: <149685.c989160831@nixpkgs.nixlore.dev>
In-Reply-To: <149685@nixpkgs.nixlore.dev>
References: <149685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149685#issuecomment-989160831
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It likely needs `gnome.polari` in `environment.systemPackages` since the package itself contains a D-Bus service too.

We should probably either add a NixOS module as you mention or drop Polari from Nixpkgs altogether (personally, I am trying to reduce the number of software I maintain to a more manageable level).
