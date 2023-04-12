From: "fkz" <fkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There's two "sad" packages, with one being not used at-all + unused nix files + perhaps even more
Date: Wed, 12 Apr 2023 08:25:34 +0000
Message-ID: <225489.c1504868926@nixpkgs.nixlore.dev>
In-Reply-To: <225489@nixpkgs.nixlore.dev>
References: <225489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225489#issuecomment-1504868926
X-GitHub-Login: fkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `sad` package of which I'm the maintainer has nothing to do with the other `sad` package, these are completely different packages. I am not using this application anymore, it is commented (and probably broken) since at least c8c80478e145 and b4dd96b2062aedf16d738b7e39c453ce9cf35574, which were committed in July 2020. This is nearly 3 years ago. I'm not maintaining it anymore.

So yes, let's remove it. I think deleting the folder `applications/science/logic/sad` and the commented reference in all-packages.nix should remove all references to it.
