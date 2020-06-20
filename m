From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python (distutils): Set LDSHARED for cross compilation
Date: Sat, 20 Jun 2020 15:22:07 +0000
Message-ID: <91171.c647009030@nixpkgs.nixlore.dev>
In-Reply-To: <91171@nixpkgs.nixlore.dev>
References: <91171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91171#issuecomment-647009030
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It also seems like we currently leak some invalid Nix store references into LDSHARED:

That's (partially) done on purpose https://github.com/NixOS/nixpkgs/issues/51668.
