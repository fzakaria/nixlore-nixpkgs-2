From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskellPackages.http2 not building on aarch64-darwin
Date: Tue, 01 Feb 2022 14:25:02 +0000
Message-ID: <157619.c1026899301@nixpkgs.nixlore.dev>
In-Reply-To: <157619@nixpkgs.nixlore.dev>
References: <157619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157619#issuecomment-1026899301
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can't update to 3.0.3 it seems, as it requires aeson >= 2; You could try patching 3.0.2 instead and PRing that.
