From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Build Electron from source
Date: Sat, 25 Feb 2023 17:41:23 +0000
Message-ID: <207766.c1445166843@nixpkgs.nixlore.dev>
In-Reply-To: <207766@nixpkgs.nixlore.dev>
References: <207766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207766#issuecomment-1445166843
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> unsure if we want to package multiple versions of electron from source, or just fall back to binaries when an application _requires_ an older electron version?

I think we should package multiple versions. Packages often only work with one of them and it would be nice to have as many packages as possible profit from electron built from source. Would the expressions for the different versions of electron differ a lot?
However this PR might be easier to review if we focus on one version. Other versions could be added in a follow-up PR.
