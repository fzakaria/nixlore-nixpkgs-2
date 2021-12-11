From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] audacity: fix unclean shutdown due to sqlite error
Date: Sat, 11 Dec 2021 12:40:01 +0000
Message-ID: <150115.c991629466@nixpkgs.nixlore.dev>
In-Reply-To: <150115@nixpkgs.nixlore.dev>
References: <150115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150115#issuecomment-991629466
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the warnings you are seeing are compiler warnings that are not specific to the patch being applied. The unpatched build already has many compiler warnings (cf. [hydra log](https://hydra.nixos.org/build/158646028/nixlog/1) of the current derivation).

On the topic of reviewing, there is no strict review process AFAIK. There is a chapter on reviews in [the nixpkgs manual](https://nixos.org/manual/nixpkgs/stable/#chap-reviewing-contributions), though that might not be applicable for all situations and is not the official policy as stated at the beginning of the section. I think approving the changes on GitHub (Files changed → Review changes → Approve) and describing what you’ve done should be enough in this case.
