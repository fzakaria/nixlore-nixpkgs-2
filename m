From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.55.0 -> 1.55.2
Date: Sun, 27 Mar 2022 00:38:37 +0000
Message-ID: <165745.r922370604@nixpkgs.nixlore.dev>
In-Reply-To: <165745@nixpkgs.nixlore.dev>
References: <165745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165745#pullrequestreview-922370604
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changelogs:
- https://github.com/matrix-org/synapse/releases/tag/v1.55.1
- https://github.com/matrix-org/synapse/releases/tag/v1.55.2

As we have jinja2 3.0.x in nixpkgs on master and release-21.11 afaict, this should not affect us.
IMO it still makes sense to merge this, so we notice if and when someone updates jinja2 to 3.1.x

Reviewed-by: ajs124 <ajs124@users.noreply.github.com>
