From: "Pauan" <Pauan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustup does not work when installed through `environment.systemPackages`
Date: Mon, 06 Feb 2023 15:03:12 +0000
Message-ID: <99301.c1419225467@nixpkgs.nixlore.dev>
In-Reply-To: <99301@nixpkgs.nixlore.dev>
References: <99301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99301#issuecomment-1419225467
X-GitHub-Login: Pauan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Munksgaard You're right, `rustup` automatically installs cargo, you should not need to install it separately.
