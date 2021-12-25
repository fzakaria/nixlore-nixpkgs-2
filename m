From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/25] rewrite autoPatchelfHook in python
Date: Sat, 25 Dec 2021 00:40:34 +0000
Message-ID: <149731.r839996456@nixpkgs.nixlore.dev>
In-Reply-To: <149731@nixpkgs.nixlore.dev>
References: <149731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149731#pullrequestreview-839996456
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mostly nitpicks from me, however I'm adding @svanderburg to the reviewers since he's built something similar for patching the Android SDK back then, which is why `autoPatchelfHook` can be used in a standalone way in order to support that use case. Since I'm not familiar with Android SDK packaging in nixpkgs, he's a better canidate for making sure that it still works after we merge this very pull request.

See also his [blog post](http://sandervanderburg.blogspot.com/2018/10/auto-patching-prebuilt-binary-software.html), particularly the `Follow up` section.
