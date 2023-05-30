From: "thilobillerbeck" <thilobillerbeck@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pocketbase: 0.15.3 -> 0.16.3
Date: Tue, 30 May 2023 17:52:17 +0000
Message-ID: <233615.c1568838227@nixpkgs.nixlore.dev>
In-Reply-To: <233615@nixpkgs.nixlore.dev>
References: <233615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233615#issuecomment-1568838227
X-GitHub-Login: thilobillerbeck
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As pointed out in the discussion forum, it seems to be safe to remove `update` for now, but we should be careful when updating in regards of upcoming changes in the patched file. A suggestion that was made and maybe will be handled by the project is a warning when trying to update through nix or docker built versions.

I think it is safe and a good approach to remove the update function for now. We could think about patching some kind of error message function, that tells the user why update is not available, inside there, but I don't know if this is small enough of a change to be applicable to nixpkgs or if this is a bit out of scope. @dit7ya what's your opinion on that?
