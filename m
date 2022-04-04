From: "whiteley" <whiteley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] zoom.us: darwin support
Date: Mon, 04 Apr 2022 23:49:05 +0000
Message-ID: <166428.c1088128703@nixpkgs.nixlore.dev>
In-Reply-To: <166428@nixpkgs.nixlore.dev>
References: <166428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166428#issuecomment-1088128703
X-GitHub-Login: whiteley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar I've updated it similar to what you suggested. It makes sense to me that it would be preferred to have smaller patches though I also think it would be nice to have definitions for packages such as this and slack and others follow similar patterns to be used on Linux, Darwin, etc.

I made version pull from a set as well since the "stable" version on Darwin and Linux is often different.

Would it be preferable on the `installPhase` to change the set so the identical Darwin cases are not repeated?
