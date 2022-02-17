From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Make `lib` more unified and overridable
Date: Thu, 17 Feb 2022 04:31:18 +0000
Message-ID: <157056.c1042565312@nixpkgs.nixlore.dev>
In-Reply-To: <157056@nixpkgs.nixlore.dev>
References: <157056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157056#issuecomment-1042565312
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think passing more parameters is good. People not liking passing individual parameters skirts the danger of state/entanglement. I still think the fundamental difference between overlays and this is and overlays are for overriding dependencies, and this is not.

Put another way, if we only extended package sets with downstream packages, and never modified upstream ones, I would not approve of overlays.
