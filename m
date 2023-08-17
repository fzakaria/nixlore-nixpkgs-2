From: "r0hit05" <r0hit05@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add KiKit and dependencies
Date: Thu, 17 Aug 2023 07:01:50 +0000
Message-ID: <211829.c1681736290@nixpkgs.nixlore.dev>
In-Reply-To: <211829@nixpkgs.nixlore.dev>
References: <211829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211829#issuecomment-1681736290
X-GitHub-Login: r0hit05
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We did not realise that a PR for kikit already exists. We ended up repeating a lot of this work over in #249464. Compared to this PR, it seems like we have added newer versions of certain dependencies. We have also added a kicad package set that can be used with a new `withPackages` helper on kicad.

Sorry for the redundant work!
