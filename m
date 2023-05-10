From: "permahorse" <permahorse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] houdini: 18.5.596 -> 19.5.569
Date: Wed, 10 May 2023 16:09:01 +0000
Message-ID: <230832.c1542471223@nixpkgs.nixlore.dev>
In-Reply-To: <230832@nixpkgs.nixlore.dev>
References: <230832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230832#issuecomment-1542471223
X-GitHub-Login: permahorse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> While update commits can certainly include all the changes required for the update compared to the previous version, in this case the previous version was already broken (I assume?). I think I'd prefer you put the things you did into separate commits. Fix up the drv first, then upgrade to v19 + things that are different for v19 specifically.

split the update into 2 commits: one fixes FHS env, second updates version.
i have not tried to build the 18.5 original package, but i bet it was not fully functional, as for example opencl parts and karma parts did not change that much in houdini from 18.5->19.5.  
therefore i've just packed all changes to FHS in one commit (not splitting into something that fixes particularly version 18.5 and something new required only in 19.5)
