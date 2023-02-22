From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] citrix_workspace: 22.12.0 -> 23.02.0
Date: Wed, 22 Feb 2023 12:50:36 +0000
Message-ID: <217281.c1439965569@nixpkgs.nixlore.dev>
In-Reply-To: <217281@nixpkgs.nixlore.dev>
References: <217281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217281#issuecomment-1439965569
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't backport the removal into release-22.11. Instead `meta.knownVulnerabilities` should be set there. Can you take care of that?
