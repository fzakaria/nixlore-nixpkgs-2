From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] am2r: init at 29
Date: Fri, 25 Nov 2022 20:37:12 +0000
Message-ID: <186726.c1327872628@nixpkgs.nixlore.dev>
In-Reply-To: <186726@nixpkgs.nixlore.dev>
References: <186726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186726#issuecomment-1327872628
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apologies for the late reply! I currently don't have the time to work on this, so absolutely feel free to open your own PR in favour of this one. It'll most likely get merged quicker as I imagine i wont be able to address the feedback any time soon.

One bit of advice I have is that it would be preferable to use the official tooling rather than doing all the logic manually inside of the derivation. The author of the official script is interested in this as well, so potential flaws with it would be best fixed upstream IMO.

This PR in its current state does use said script which ends up working fine, no need to use the appimage.
