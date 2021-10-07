From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camlboot: init unstable-2021-09-08
Date: Thu, 07 Oct 2021 21:53:42 +0000
Message-ID: <140900.c938182654@nixpkgs.nixlore.dev>
In-Reply-To: <140900@nixpkgs.nixlore.dev>
References: <140900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140900#issuecomment-938182654
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree, it makes the bootstrapping logic easier to reason about. This would probably require some patching as the bootstrapping logic is done using makefiles which build previous steps' executables as targets. Hopefully upstream will be receptive to changes allowing this.
