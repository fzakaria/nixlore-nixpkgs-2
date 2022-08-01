From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab-runner module re-registers too often.
Date: Mon, 01 Aug 2022 08:51:19 +0000
Message-ID: <158284.c1200909017@nixpkgs.nixlore.dev>
In-Reply-To: <158284@nixpkgs.nixlore.dev>
References: <158284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158284#issuecomment-1200909017
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am interested in this behavior as well, I am not comfortable with having the registration token available to the module. I can understand why the current module is the way it is, so maybe it could be a side module or just skips the registration if the runner has a token already set in the nix module.
