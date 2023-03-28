From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.reason-native.qcheck-rely: remove
Date: Tue, 28 Mar 2023 20:06:21 +0000
Message-ID: <223606.c1487526160@nixpkgs.nixlore.dev>
In-Reply-To: <223606@nixpkgs.nixlore.dev>
References: <223606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223606#issuecomment-1487526160
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It isn't unmaintened. 

This package hasn't received an update in 3 years:
https://github.com/reasonml/reason-native/tree/master/src/qcheck-rely

Reason project is [unfortunately] dead.

> Upstream used version 0.9 of qcheck and version 0.9 it still build. check haven't reached 1.0 so maybe we can add another qcheck version ?

Not sure this is a good idea.
If this package ever gets updated at upstream it can be re-packaged then.
