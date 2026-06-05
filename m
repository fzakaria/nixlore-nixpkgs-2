From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib.types: Add postTransform
Date: Fri, 05 Jun 2026 16:31:06 +0000
Message-ID: <163601.c4633528842@nixpkgs.nixlore.dev>
In-Reply-To: <163601@nixpkgs.nixlore.dev>
References: <163601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163601#issuecomment-4633528842
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hypothetically `coercedTo` could then be `either (postTransform f a) b`, but that probably reduces performance. Instead, worth comparing behavior.
