From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] meshoptimizer: init at unstable-2023-03-22
Date: Wed, 29 Mar 2023 14:51:15 +0000
Message-ID: <223572.c1488776681@nixpkgs.nixlore.dev>
In-Reply-To: <223572@nixpkgs.nixlore.dev>
References: <223572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223572#issuecomment-1488776681
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have adjusted the commits over at my branch https://github.com/NixOS/nixpkgs/compare/master...nagy:nixpkgs:add-gltfpack . You can pick those commits if you want. I tried to push to your branch, but I dont have access.

While the `gltfpack` binary works now, none of the outputs contain the include files or library files of the library itself. That is a bit unfortunate, maybe we want to try to fix that as well.
