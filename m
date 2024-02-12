From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to set up credentials: Protocol error with systemd 254
Date: Mon, 12 Feb 2024 10:03:40 +0000
Message-ID: <258371.c1938363466@nixpkgs.nixlore.dev>
In-Reply-To: <258371@nixpkgs.nixlore.dev>
References: <258371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258371#issuecomment-1938363466
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PetarKirov yes, but it needs to be backported to systemd 255.2 (which is nixos-unstable atm), or wait for new release. I submitted wahjava/systemd@af5796708d8d8c5501befa187c66cf3deeb80ae6 which was rejected, but it's what I'm using in my setup until a new systemd release with the fix makes it to nixpkgs.
