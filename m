From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grafana-agent: 0.20.0 -> 0.21.2
Date: Wed, 08 Dec 2021 21:55:02 +0000
Message-ID: <149206.c989245417@nixpkgs.nixlore.dev>
In-Reply-To: <149206@nixpkgs.nixlore.dev>
References: <149206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149206#issuecomment-989245417
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

21.05 is on 0.13.1, which is wayy outdated, but according to https://github.com/advisories/GHSA-9c4x-5hgq-q3wh not affected :laughing: 

There have been quite some (breaking) changes in the meantime, according to https://github.com/grafana/agent/blob/main/docs/upgrade-guide/_index.md. I'm not sure we should bring this to 21.05, considering it runs EOL soon anyways.

People migrating to 21.11 will need to migrate their configs (if affected by this).
