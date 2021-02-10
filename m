From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinelerra: unbreak the build (make compatible with gcc10)
Date: Wed, 10 Feb 2021 22:10:49 +0000
Message-ID: <112680.c777069966@nixpkgs.nixlore.dev>
In-Reply-To: <112680@nixpkgs.nixlore.dev>
References: <112680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112680#issuecomment-777069966
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I switched to the canonical upstream (without bumping the revision -- there are just a couple commits and they only pertain comments and such, this way the pull request is easier to trust). I also cleaned up the build description a little bit, but I'd prefer to leave `buildInputs` as it is because I'm not actually a user of cinelerra and hence cannot test functionality. I just wanted to unbreak the build :-)
