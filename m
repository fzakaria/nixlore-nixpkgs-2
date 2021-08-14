From: "workflow" <workflow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Audio Support for Dell XPS 17 9700
Date: Sat, 14 Aug 2021 03:28:57 +0000
Message-ID: <130882.c898809781@nixpkgs.nixlore.dev>
In-Reply-To: <130882@nixpkgs.nixlore.dev>
References: <130882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/130882#issuecomment-898809781
X-GitHub-Login: workflow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW the [following patch](https://github.com/workflow/nixos-config/commit/0548a8f26b2abcbb850c92000378cbc6d2fbef5b#diff-2012741984b7b6adbf53dffb89074491c88bd566044996e7163dff885a9c5a4a) should fix audio on the XPS9700 on all Kernels `5.11` and above

(tested on `5.13.9`)

and in this case there's no need to build the module linked above.
Of course this doesn't help if you want to remain on the LTS kernel. (`5.10.x`)
