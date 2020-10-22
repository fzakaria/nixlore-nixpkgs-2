From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linbox: backport upstream fixes
Date: Thu, 22 Oct 2020 22:03:00 +0000
Message-ID: <101382.c714787339@nixpkgs.nixlore.dev>
In-Reply-To: <101382@nixpkgs.nixlore.dev>
References: <101382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101382#issuecomment-714787339
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clarified TODO comments following @SuperSandro2000's comment. Thank you!
Removed unnecessary `fetchpatch` that had been used but I decided to patch only relevant files to minimize risks to introduce unintended side-effects.
