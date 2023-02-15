From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Python blackd not working
Date: Wed, 15 Feb 2023 07:28:02 +0000
Message-ID: <216346.c1430873671@nixpkgs.nixlore.dev>
In-Reply-To: <216346@nixpkgs.nixlore.dev>
References: <216346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216346#issuecomment-1430873671
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python packages can't find each other when they are installed separate from each other. The Nixpkgs documentation shows how to use `python3.withPackages`. Note the downside of this approach is that it also installs the interpreter which may collide with any other Python environment you installed.
