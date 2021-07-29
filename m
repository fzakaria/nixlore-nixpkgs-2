From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [Backport release-21.05] step-ca: 0.15.15 -> 0.16.0
Date: Thu, 29 Jul 2021 19:54:57 +0000
Message-ID: <131958.c889416398@nixpkgs.nixlore.dev>
In-Reply-To: <131958@nixpkgs.nixlore.dev>
References: <131958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131958#issuecomment-889416398
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What does "messing everything up security wise" mean?

Either there are declared security vulnerabilities or there are not. We do not bump things just on the vague idea that there _might_ be security fixes. What upstream says is "supported" is neither here nor there, as I said, 90% of projects "support" either a) nothing or b) only the absolute latest version - which would mean that most of our packages had to be updated all the time, making a stable branch an impossibility.

On top of that, what upstream say is "non-breaking" and what people actually running the software in production experience are often very different.

(sorry, unnecessarily grumpy today)
