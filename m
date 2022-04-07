From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flint: set enableParallelBuilding = true
Date: Thu, 07 Apr 2022 15:10:51 +0000
Message-ID: <167690.c1091860821@nixpkgs.nixlore.dev>
In-Reply-To: <167690@nixpkgs.nixlore.dev>
References: <167690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167690#issuecomment-1091860821
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for merging!

For the Hydra question, I was wondering about Sage. This may sound weird in a FLINT PR, but the reason I want faster FLINT builds is because Sage uses an overridden version of FLINT; if Sage is not built on Hydra (as it doesn't seem to be on aarch64), then ofBorg has to rebuild FLINT often.
