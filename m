From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dolphin-emu-beta: fix darwin build
Date: Fri, 09 Sep 2022 12:15:11 +0000
Message-ID: <190373.c1241904829@nixpkgs.nixlore.dev>
In-Reply-To: <190373@nixpkgs.nixlore.dev>
References: <190373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190373#issuecomment-1241904829
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, that's weird. `nixpkgs-review` on my `x86_64-darwin` machine seems to finish cmake's setup phase just fine. Not sure what could be causing that, guess I'll devendor `minizip` to see if that fixes it.

Edit: Hmm, it looks like `minizip-ng` is used which isn't currently packaged. We might be better off trying to fix the version from submodules.
