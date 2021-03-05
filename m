From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] wire-desktop: linux 3.21.2936 -> 3.22.2937
Date: Fri, 05 Mar 2021 16:02:57 +0000
Message-ID: <115180.c791513552@nixpkgs.nixlore.dev>
In-Reply-To: <115180@nixpkgs.nixlore.dev>
References: <115180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115180#issuecomment-791513552
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm hesitant to add the runHook suggestions because those phases don't seem to be necessary in this case and more moving parts means more places to mess things up. This expression really just installs a .deb or .pkg, however, I will make the changes if reviewers say they're desirable.

Please read https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md. So far I don't know any case where it broke something.
