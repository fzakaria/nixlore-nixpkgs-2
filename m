From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CONTRIBUTING: rebase master to staging without pinging people
Date: Thu, 31 Mar 2022 17:43:32 +0000
Message-ID: <166472.c1084916761@nixpkgs.nixlore.dev>
In-Reply-To: <166472@nixpkgs.nixlore.dev>
References: <166472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166472#issuecomment-1084916761
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Feels like this could be solved in ofborg instead, at least for the most common cases? Just have a list of valid branch targets (master, staging, release-XX.YY), then pick the one with lowest distance to merge base for the pings.
