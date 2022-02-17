From: "mannp" <mannp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Request < tauon > package update from 6.7.1 to 7.01
Date: Thu, 17 Feb 2022 14:41:12 +0000
Message-ID: <158150.c1043020837@nixpkgs.nixlore.dev>
In-Reply-To: <158150@nixpkgs.nixlore.dev>
References: <158150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158150#issuecomment-1043020837
X-GitHub-Login: mannp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It mostly works but I have a mixed-DPI setup and running with the X11 backend in Xwayland is notoriously blurry on scaled monitors which is a bit annoying. The native wayland backend in SDL does not have that problem but SDL also does not handle DPI changes in any way so when moving between screens with different scaling factors, first the viewport goes out of sync with window size and once it relayouts itself it does not rescale for the new DPI.
> 
> I reported the replaygain issue and that indeed got fixed in a matter of hours.
> 
> I usually just fetch and build PRs manually but yes, from a glance at the docs `nixpkgs-review` seems to do all that in one command.

v7.1.1 is out @jansol and appears to have some of your requested changes included already ...
