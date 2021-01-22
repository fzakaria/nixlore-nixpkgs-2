From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Google set to limit Chromium usage of Google APIs
Date: Fri, 22 Jan 2021 02:25:03 +0000
Message-ID: <110245.c765069712@nixpkgs.nixlore.dev>
In-Reply-To: <110245@nixpkgs.nixlore.dev>
References: <110245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110245#issuecomment-765069712
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Further discussion

 - https://groups.google.com/a/chromium.org/g/embedder-dev/c/NXm7GIKTNTE/m/ec6ArH9SBwAJ

With actual "answer"

 - https://groups.google.com/a/chromium.org/g/embedder-dev/c/NXm7GIKTNTE/m/Qxcew5lfCAAJ

* * *

**edit** looks like this was cross-posted across two lists... I was confused by the interface... the content was already in the previous link.

* * *

Basically, unless Google backtracks, the API key will become unusable for a distro-level deployment. We could continue providing the derivation, with bring-your-own API keys. This would be expensive to build for end-users.

I wonder if the keys are trivially replaceable in the resulting binary though. If they are, we could produce prebuilt *unusable* binaries, and let users "finish" the build with their own keys.

**edit**: The archlinux devs state that [environment variables can be used for those](https://lists.archlinux.org/pipermail/arch-dev-public/2021-January/030271.html).

* * *
Pinging @jonringer and @worldofpeace as we probably will have to apply the same resolution to 20.09.
