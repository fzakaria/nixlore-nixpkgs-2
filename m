From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tzdata: revert to fat format
Date: Fri, 06 Nov 2020 11:32:25 +0000
Message-ID: <102946.c723032533@nixpkgs.nixlore.dev>
In-Reply-To: <102946@nixpkgs.nixlore.dev>
References: <102946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102946#issuecomment-723032533
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How wide are the breakages? Can we do it on staging-next?

Channel blocking. https://hydra.nixos.org/build/129869656

If reverting to the old format while keeping the latest version of tzdata is enough, then let's do that. Wel'll need to undo the disabling of the tests as well then and this needs to target staging-next.
