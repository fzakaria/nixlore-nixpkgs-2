From: "joshuajbennett" <joshuajbennett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: Improve caching for multiLayered docker builds
Date: Thu, 23 Jun 2022 20:33:37 +0000
Message-ID: <178497.c1164847988@nixpkgs.nixlore.dev>
In-Reply-To: <178497@nixpkgs.nixlore.dev>
References: <178497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178497#issuecomment-1164847988
X-GitHub-Login: joshuajbennett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The store path to layers strategy is somewhat contentious, and the current implementation is fragile. Work has been done to make it pluggable, but the author did not manage to complete it (#122608). We've inherited this jq mess and I honestly don't have the time or energy to reverse engineer it for the purpose of reviewing a solution that adds to this tech debt. (and I'm sorry for that) We need to move to something like #122608's python port (but perhaps not the added features just yet).

Understand the need to avoid adding more tech debt. I have a local version of this that works fine for my purposes, and will look forward to a better rework to allow more flexibility in the layering strategy in some future release.
