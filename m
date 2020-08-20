From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] Add matrix corporal
Date: Thu, 20 Aug 2020 19:10:46 +0000
Message-ID: <93777.c677847396@nixpkgs.nixlore.dev>
In-Reply-To: <93777@nixpkgs.nixlore.dev>
References: <93777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93777#issuecomment-677847396
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil Yeah, sorry I'll refrain from opening a PR before it's ready for review next time. I thought the Draft status would be enough to not bother anyone :F

@aanderse I think I need some help in figuring out the secrets stuff. I'm not entirely sure how I can use DynamicUser while also reading files with correct permissions and putting them in the right places.

With the current state of the module, /var/lib/matrix-corporal isn't created, and I'm not sure why
