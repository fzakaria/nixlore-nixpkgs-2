From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages: make meta.position point to the right location
Date: Sat, 13 Nov 2021 13:32:58 +0000
Message-ID: <114647.c968069395@nixpkgs.nixlore.dev>
In-Reply-To: <114647@nixpkgs.nixlore.dev>
References: <114647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114647#issuecomment-968069395
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> You could set the `pos` argument to `mkDerivation` explicitly, making the intent clear and not relying on undocumented circumstances for the position to be passed along correctly.

Would like to keep the places where we call `unsafeGetAttrPos` to a minimum, personally.
