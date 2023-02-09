From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.flax` was broken by fe0048c7f8
Date: Thu, 09 Feb 2023 23:01:34 +0000
Message-ID: <215556.c1424952766@nixpkgs.nixlore.dev>
In-Reply-To: <215556@nixpkgs.nixlore.dev>
References: <215556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215556#issuecomment-1424952766
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I understand that python-updates is a messy process. But in the case that you do not know or do not test whether a package update will build successfully, please do not update it. There is no need to upgrade flax, and the risks of pushing untested code to master are simply much higher than the reward.
