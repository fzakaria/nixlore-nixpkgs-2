From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ion: fix build on darwin
Date: Tue, 01 Dec 2020 09:11:36 +0000
Message-ID: <105395.c736332042@nixpkgs.nixlore.dev>
In-Reply-To: <105395@nixpkgs.nixlore.dev>
References: <105395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105395#issuecomment-736332042
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, you're right, but this doesn't show up in `nix-build`, only `nixpkgs-review`. Is the latter doing some extra sandboxing or something?

Yes. it enables sandboxing also on macOS.
