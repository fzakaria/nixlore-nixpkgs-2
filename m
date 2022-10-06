From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bottles: 2022.5.28-trento-3 -> 2022.7.28-brescia-2
Date: Thu, 06 Oct 2022 18:25:34 +0000
Message-ID: <181819.c1270506523@nixpkgs.nixlore.dev>
In-Reply-To: <181819@nixpkgs.nixlore.dev>
References: <181819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181819#issuecomment-1270506523
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Gave it an update on [my branch](https://github.com/SuperSamus/nixpkgs/tree/bottles).
I didn't fix any of the issues above (so I'm not making a PR), aside from not overriding libadwaita anymore.

New things:
- Removed Wine as a dependency: if someone wants to use Wine from the system, they can simply add it through `environment.systemPackages` and it works fine. No point having it here.
- Included the workaround for Vulkan of https://github.com/NixOS/nixpkgs/issues/182539#issuecomment-1270484695
- Added the mandatory `blueprint-compiler` dependency, and the optional `vkBasalt` dependency (to do the same workaround).
