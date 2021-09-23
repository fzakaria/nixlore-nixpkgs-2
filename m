From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imagemagick: add build option for JPEG XL image format
Date: Thu, 23 Sep 2021 15:41:19 +0000
Message-ID: <139160.c925931768@nixpkgs.nixlore.dev>
In-Reply-To: <139160@nixpkgs.nixlore.dev>
References: <139160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139160#issuecomment-925931768
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the PR. Unfortunately building it on staging would require to build too many dependencies, my machine is too slow for that. As imagemagick dropped below 500 reverse dependencies recently, `staging` isn't really necessary anymore. Could you rebase this on latest `master` and switch the base branch?
