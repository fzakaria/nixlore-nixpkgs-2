From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] matrix-synapse: 1.20.1 -> 1.21.0
Date: Tue, 13 Oct 2020 15:21:04 +0000
Message-ID: <100346.c707815691@nixpkgs.nixlore.dev>
In-Reply-To: <100346@nixpkgs.nixlore.dev>
References: <100346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100346#issuecomment-707815691
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I decided to skip 1.21.1 for now as it only fixes an issue with Debian packages.

Ported to 20.09 as c7c4e676677c94ff29714b43d3396d3953ad2ccd (also had to backport 9fbace91c42b859ab6a4dd7d5aadb1ee0674aea3 as it was necessary to get `matrix-synapse` to build). @Ekleog @fadenb do you think we should also push this to 20.03?
