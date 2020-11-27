From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/croc: init
Date: Fri, 27 Nov 2020 10:35:26 +0000
Message-ID: <93629.r539874035@nixpkgs.nixlore.dev>
In-Reply-To: <93629@nixpkgs.nixlore.dev>
References: <93629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93629#pullrequestreview-539874035
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Full bonus points awarded for having upstream add the ability to specify a password file 🎉 

I'm happy to merge this PR now. Thanks for your hard work. Call it a stretch goal... but if you were to submit a PR upstream to get your relevant changes into the [upstream unit](https://github.com/schollz/croc/blob/d1c2777906aab0fd54ea938a71afa79c17eda672/croc.service) I'm sure it would be greatly appreciated. Then we could open a PR in nixpkgs to stop providing our own `systemd` unit and just include+customize the upstream unit via `systemd.packages`, significantly reducing the lines of code in this module.

Reviewed-by: aanderse <aanderse@users.noreply.github.com>
