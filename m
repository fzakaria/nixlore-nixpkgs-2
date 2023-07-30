From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python311Packages.tensorflow: mark as broken
Date: Sun, 30 Jul 2023 17:10:26 +0000
Message-ID: <244660.c1657222329@nixpkgs.nixlore.dev>
In-Reply-To: <244660@nixpkgs.nixlore.dev>
References: <244660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244660#issuecomment-1657222329
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Ok that's the sort of thing that we should leave a comment about with a link to the complete failure log. Otherwise this will become mystery code

We don't know why it fails, just that it's supposed to work. That's why we use `broken`, not `disabled`. I think that's enough of a comment given that you can just try to build it to see whether it was fixed.
