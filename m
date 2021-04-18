From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pandoc: binary copied to /nix/store and to /bin
Date: Sun, 18 Apr 2021 07:55:47 +0000
Message-ID: <119597.c821950627@nixpkgs.nixlore.dev>
In-Reply-To: <119597@nixpkgs.nixlore.dev>
References: <119597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119597#issuecomment-821950627
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, yes, then the docker build code must duplicate it instead of symlinking; But it could also be hardlinking so that needs to be inspected.
