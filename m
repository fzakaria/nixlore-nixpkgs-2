From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Building gnome failed
Date: Sat, 07 May 2022 03:36:19 +0000
Message-ID: <171760.c1120124560@nixpkgs.nixlore.dev>
In-Reply-To: <171760@nixpkgs.nixlore.dev>
References: <171760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171760#issuecomment-1120124560
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing GNOME using `nix-env` is not supported, it requires various global changes that only NixOS module can do. If you want to install specific apps, you will need to list them individually.
