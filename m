From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC] [RFT] nixos/pipewire: default to wireplumber
Date: Sat, 12 Feb 2022 13:59:17 +0000
Message-ID: <159546.r880858228@nixpkgs.nixlore.dev>
In-Reply-To: <159546@nixpkgs.nixlore.dev>
References: <159546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159546#pullrequestreview-880858228
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. The main reasons that I know for customizing the media session are enabling bluetooth codecs with spotty support and things like setting up an A2DP sink. The more common config changes are all on the daemon side.

I would also like to see support for running without a session manager now that that is officially supported upstream. That is a separate topic though, and certainly should not be the default.

Reviewed-by: jansol <jansol@users.noreply.github.com>
