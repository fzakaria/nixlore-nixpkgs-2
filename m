From: "andreisergiu98" <andreisergiu98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] jackett: 0.17.668 -> 0.17.677
Date: Fri, 26 Mar 2021 11:49:50 +0000
Message-ID: <115945.c808155073@nixpkgs.nixlore.dev>
In-Reply-To: <115945@nixpkgs.nixlore.dev>
References: <115945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115945#issuecomment-808155073
X-GitHub-Login: andreisergiu98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@purcell I agree so I will close this PR for now. Jackett makes releases almost everyday so having a bot making PRs makes it easier to update.

Maybe in the future it might be worth it to create an `updateScript` similar with [Radarr](https://github.com/NixOS/nixpkgs/pull/115938), but for now I don't think so, mainly because the warning is not that annoying and can be hidden with ublock or other browser addons, also I don't think users are using the web client that much.
