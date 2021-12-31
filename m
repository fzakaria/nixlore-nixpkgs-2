From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg-portals: add portals to systemPackages
Date: Fri, 31 Dec 2021 02:33:11 +0000
Message-ID: <148344.r842139541@nixpkgs.nixlore.dev>
In-Reply-To: <148344@nixpkgs.nixlore.dev>
References: <148344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148344#pullrequestreview-842139541
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works, and the `environment.pathsToLink` seems like a good idea. A quick grep shows that virtually all DEs are just blindly adding `/share` to the list with a FIXME comment saying they should be referring to individual subdirectories instead, so I'd expect this to break sometime down the line as the DE modules are cleaned up if it's not set here.

It might be useful to mention in the comment that the issue being fixed is about making screen capture work, so one doesn't have to fire up a web browser and load up the issue page to figure that out. (I'd still keep the link so anyone interested can look up further discussion on the topic)

Reviewed-by: jansol <jansol@users.noreply.github.com>
