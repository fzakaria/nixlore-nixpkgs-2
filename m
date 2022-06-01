From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gstreamer-good: support cross-compilation
Date: Wed, 01 Jun 2022 17:57:21 +0000
Message-ID: <175647.c1143960305@nixpkgs.nixlore.dev>
In-Reply-To: <175647@nixpkgs.nixlore.dev>
References: <175647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175647#issuecomment-1143960305
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Validated that dropping orc from buildInputs doesn't change the output, checked with diffoscope.

Also, I think it's okay to keep pkg-config in depsBuildBuild, but I'll keep it in mind for the future. I'd rather not patch if it's not _really_ needed, since that may get out of date sooner than this. Thanks for the heads-up and review mehmooda!
