From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nodePackages: move to nodejs-14_x, regenerate
Date: Tue, 07 Dec 2021 22:59:49 +0000
Message-ID: <149120.c988322592@nixpkgs.nixlore.dev>
In-Reply-To: <149120@nixpkgs.nixlore.dev>
References: <149120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149120#issuecomment-988322592
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, `nodePackages.svgo` doesn't build when I regenerate nodePackages with nodejs-14 either. What's the relationship here?

It seems that changes to node2nix are ultimately needed so that it outputs package lock files in the format expected by Node 16. Right now it outputs the older format, so packages can only be built with 14.
