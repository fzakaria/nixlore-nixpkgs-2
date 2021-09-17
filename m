From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: webkitgtk fails to build on both hydra (out of disk) and locally (OOM)
Date: Fri, 17 Sep 2021 04:16:40 +0000
Message-ID: <123800.c921446443@nixpkgs.nixlore.dev>
In-Reply-To: <123800@nixpkgs.nixlore.dev>
References: <123800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123800#issuecomment-921446443
X-GitHub-Login: alex-ameen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey did you find a way to get your build to succeed? I haven't been able to rebuild my system in over a week because of ( what I believe is ) this same issue.

Basically whenever the rebuild hits `webkitgtk` the whole box gets thrashed. I've got a new Intel CPU and 32Gb of memory so unless `webkitgtk` devs are expecting folks to be building on a server farm I can't imagine that I have a real resource issue.

From what I can tell the build gets locked up on `cc1plus` building something something "DerivedSources", most of my logs look identical to yours. Usually I have to force the box to shutdown by killing the power/unplugging because `ninja` or whatever trendy bullshit build system they are using is hogging so badly that Linux can't even respond to a power off request...

Apologies for the frustration; but this has been making me nuts.
