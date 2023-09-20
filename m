From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opentofu: init at v1.6.0-alpha1
Date: Wed, 20 Sep 2023 17:23:43 +0000
Message-ID: <256307.r1636164809@nixpkgs.nixlore.dev>
In-Reply-To: <256307@nixpkgs.nixlore.dev>
References: <256307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256307#pullrequestreview-1636164809
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I'm not a fan of the current derivation name `opentofu.opentofu_unstable`. I don't think it's intended, and the name is this long because `callPackage` accesses an object that contains `opentofu_unstable` field. Could we simplify that to just `opentofu`?
