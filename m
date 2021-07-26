From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] nixos/{syncoid,sanoid}: Improve ZFS permission delegation
Date: Mon, 26 Jul 2021 08:22:36 +0000
Message-ID: <131118.c886487574@nixpkgs.nixlore.dev>
In-Reply-To: <131118@nixpkgs.nixlore.dev>
References: <131118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131118#issuecomment-886487574
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ju1m I've addressed your remarks, I've also rebased everything together as I want it to look now.

I've also added checks in the tests to make sure that we don't leave any permissions behind after execution of units. Then I also added the tests to the package so it's easy to run the tests by building `syncoid.tests` :slightly_smiling_face: 

I'm currently running these syncoid/sanoid services on all my systems, seems fine so far :slightly_smiling_face:
