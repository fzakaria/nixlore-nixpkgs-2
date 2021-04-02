From: "charles-dyfis-net" <charles-dyfis-net@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] curaLulzbot: Move from Python 3.8 back to 3.6 to avoid showstopper bugs
Date: Fri, 02 Apr 2021 15:59:54 +0000
Message-ID: <104205.c812591376@nixpkgs.nixlore.dev>
In-Reply-To: <104205@nixpkgs.nixlore.dev>
References: <104205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104205#issuecomment-812591376
X-GitHub-Login: charles-dyfis-net
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> One place where I'd appreciate feedback is on whether it's acceptable to have the change making numpy for Python 3.6 available (vs being in a gap between Python 3.4-and-older using numpy 1.16, and Python 3.8-and-newer using Numpy 1.20) inside the same commitish as the rest of the work, or whether it should be split either into its own commit, or into a completely separate PR.

@FRidh, it looks like you're involved in numpy derivation maintenance -- are you the right person to ask on the above?
