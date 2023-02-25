From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build Electron from source
Date: Sat, 25 Feb 2023 18:45:14 +0000
Message-ID: <207766.c1445179700@nixpkgs.nixlore.dev>
In-Reply-To: <207766@nixpkgs.nixlore.dev>
References: <207766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207766#issuecomment-1445179700
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't thing we should be messing with `electron` packages at this stage.

What makes you think that? Shouldn't the output be the same? Why shouldn't it be?



> And only after testing we can rename `electron` to `electron-bin` and alias `electron-oss` to `electron` in another PR.

If the from source build works as expected we can just delete the bin variant. Or for which usecase do we need both?
