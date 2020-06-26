From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] searx: allow running on priviledged ports.
Date: Fri, 26 Jun 2020 11:12:07 +0000
Message-ID: <91587.r438210756@nixpkgs.nixlore.dev>
In-Reply-To: <91587@nixpkgs.nixlore.dev>
References: <91587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91587#pullrequestreview-438210756
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Instead of running searx as root you should add `CAP_NET_BIND_SERVICE` if you want it to run on a privileged port. Running it as root gives it far too many capabilities by default.
