From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] houdini: 18.5.596 -> 19.5.569
Date: Wed, 10 May 2023 10:41:11 +0000
Message-ID: <230832.c1541905517@nixpkgs.nixlore.dev>
In-Reply-To: <230832@nixpkgs.nixlore.dev>
References: <230832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230832#issuecomment-1541905517
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While update commits can certainly include all the changes required for the update compared to the previous version, in this case the previous version was already broken (I assume?). I think I'd prefer you put the things you did into separate commits. Fix up the drv first, then upgrade to v19 + things that are different for v19 specifically.
