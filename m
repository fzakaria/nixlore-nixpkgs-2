From: "DanielSidhion" <DanielSidhion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: snaps created with snapTools.makeSnap are broken if used with snapd >=2.36
Date: Thu, 07 Mar 2024 15:18:06 +0000
Message-ID: <100618.c1983736272@nixpkgs.nixlore.dev>
In-Reply-To: <100618@nixpkgs.nixlore.dev>
References: <100618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100618#issuecomment-1983736272
X-GitHub-Login: DanielSidhion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Apologies for the ping, but I think there's nobody else with any context about this)
@Staff-d @charlycoste I opened https://github.com/NixOS/nixpkgs/pull/293416 to remove `snapTools` from Nixpkgs since it looks like there isn't a straightforward fix for this. Since you both seem to have looked into this as well, can you let me know if you see any way to fix things, or if you're ok with the removal?

The PR has a bit more details about the reasoning for the removal.
