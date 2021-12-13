From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: 3.21.2 -> 3.22.1
Date: Mon, 13 Dec 2021 04:35:07 +0000
Message-ID: <147818.c992103895@nixpkgs.nixlore.dev>
In-Reply-To: <147818@nixpkgs.nixlore.dev>
References: <147818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147818#issuecomment-992103895
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's timing out building llvm, but I see it is building successfully on trunk https://hydra.nixos.org/build/160256197, either the version bump causes a performance regression or maybe this is something that affects ofborg and not hydra. Darwin ofborg and hydra are slightly different, but I don't remember the specifics.
