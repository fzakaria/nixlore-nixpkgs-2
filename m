From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruby: improve reproducibility of gem builds
Date: Wed, 19 May 2021 21:41:10 +0000
Message-ID: <123732.c844494090@nixpkgs.nixlore.dev>
In-Reply-To: <123732@nixpkgs.nixlore.dev>
References: <123732@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123732#issuecomment-844494090
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great, I did a checkout and nokogiri + racc are now reproducible! I just looked at that folder and it's indeed empty (at least for nokogiri), so no harm in deleting it.

LGTM, regex should indeed only match that folder.
