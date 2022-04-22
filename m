From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wine64: improve Darwin support
Date: Fri, 22 Apr 2022 13:06:30 +0000
Message-ID: <160256.c1106496012@nixpkgs.nixlore.dev>
In-Reply-To: <160256@nixpkgs.nixlore.dev>
References: <160256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160256#issuecomment-1106496012
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I opened #169782 to disable building MoltenVK on Hydra. I deferred on Wine64 for now because `wine64Packages.minimal` doesn’t pull in MoltenVK. This assumes Hydra won’t try to build `wine64Packages.base` or `wine64Packages.full` when one of the dependencies doesn’t build (I’m not super familiar with Hydra, so that may not be a good assumption).
