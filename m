From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tensorflow: update to 2.3.0
Date: Wed, 23 Sep 2020 04:44:22 +0000
Message-ID: <95824.c697130889@nixpkgs.nixlore.dev>
In-Reply-To: <95824@nixpkgs.nixlore.dev>
References: <95824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95824#issuecomment-697130889
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently build fails with that on https://github.com/NixOS/nixpkgs/pull/98522
```
ERROR: Could not find a version that satisfies the requirement tensorboard<3,>=2.3.0 (from tensorflow-cpu==2.3.0) (from versions: none)
ERROR: No matching distribution found for tensorboard<3,>=2.3.0 (from tensorflow-cpu==2.3.0)
```
For that PR so both would have to be upgraded simultaneously
