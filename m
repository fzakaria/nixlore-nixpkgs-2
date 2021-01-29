From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pipewire: 0.3.18 -> 0.3.21
Date: Fri, 29 Jan 2021 18:43:49 +0000
Message-ID: <110615.c769980318@nixpkgs.nixlore.dev>
In-Reply-To: <110615@nixpkgs.nixlore.dev>
References: <110615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110615#issuecomment-769980318
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is more of a suggestion for future PRs, but I found #111076 interesting. For Mattermost (completely unrelated to pipewire), the corresponding NixOS module parses the default JSON config file provided by the package, instead of duplicating most of the data in it. A similar idea could be used in pipewire, even though SPA JSON is not quite JSON. A possible downside of doing this is explained in the linked issue.
