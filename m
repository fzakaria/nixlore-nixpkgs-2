From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Fix #98209. Test all agda packages
Date: Thu, 04 Feb 2021 17:11:01 +0000
Message-ID: <98214.c773466378@nixpkgs.nixlore.dev>
In-Reply-To: <98214@nixpkgs.nixlore.dev>
References: <98214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98214#issuecomment-773466378
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> 
> @alexarice I only want to have _either_ testing all agda libraries in the nixos test, _or_ testing each agda library in each `agdaPackages.mylib.passthru.tests.build`. What's better? I think the second one.

The second one makes sense to me. In one of the recent PRs, it seemed like ofborg tested downsteam packages automatically? or is this me imagining things
