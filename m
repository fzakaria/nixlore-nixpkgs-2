From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cudatoolkit not building
Date: Fri, 17 Sep 2021 05:37:27 +0000
Message-ID: <138215.c921513364@nixpkgs.nixlore.dev>
In-Reply-To: <138215@nixpkgs.nixlore.dev>
References: <138215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/138215#issuecomment-921513364
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks for pointing this out. You're right that this has already been fixed in patchelf, but it will be a while before the next patchelf release is cut and merged via staging-next. Until then, I think it's worthwhile to work around this - please take a look at https://github.com/NixOS/nixpkgs/pull/138231 and let me know if that fixes your issue.
