From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/kubernetes: extract module from nixpkgs into out-of-tree flake
Date: Fri, 05 Mar 2021 12:49:31 +0000
Message-ID: <115179.c791399001@nixpkgs.nixlore.dev>
In-Reply-To: <115179@nixpkgs.nixlore.dev>
References: <115179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/115179#issuecomment-791399001
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I too had forgotten that... :scream: 

Anyway, to get the ball rolling, I'd like to suggest a starting approach.

Let's create a repo (we can always transfer it to nixos community afterwards) containing the simplified, barebones "nixpkgs module" of the future. That way we can start work together by simply disabling the in-tree module and using the "vendored" one. Eventually we'll have that and the "high level" module or modules, and we can merge the barebones one back into nixpkgs.
