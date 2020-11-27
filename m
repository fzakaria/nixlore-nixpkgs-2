From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRubyGem: fix to support bundler install --redownload
Date: Fri, 27 Nov 2020 10:21:51 +0000
Message-ID: <104977.c734761454@nixpkgs.nixlore.dev>
In-Reply-To: <104977@nixpkgs.nixlore.dev>
References: <104977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104977#issuecomment-734761454
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a quick look and it makes sense. The main downside is that it will increase all the program's closure sizes, even those that are not being used for development. Can this be enabled with a flag instead?
