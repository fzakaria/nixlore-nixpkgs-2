From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: 2.4.1 -> 2.4.2
Date: Sat, 08 Aug 2020 05:16:43 +0000
Message-ID: <93761.c670826193@nixpkgs.nixlore.dev>
In-Reply-To: <93761@nixpkgs.nixlore.dev>
References: <93761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93761#issuecomment-670826193
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately bisect points to 60d89e579393e1e5f72c529775773b9fa20925e5 (part of #94296) as the first bad commit… (audacity used to be building on both parents of this merge, but on the merge.)
