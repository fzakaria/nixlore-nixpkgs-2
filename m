From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Partial revert of #76542's strict hostname checks
Date: Sun, 16 Aug 2020 12:56:37 +0000
Message-ID: <94022.c674523449@nixpkgs.nixlore.dev>
In-Reply-To: <94022@nixpkgs.nixlore.dev>
References: <94022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94022#issuecomment-674523449
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@arianvp can you elaborate how this breaks these machines? If we're just talking about hostnames being sent over DHCP, that should still work (`hostnamectl set-hostname --transient foo.bar.baz`)
