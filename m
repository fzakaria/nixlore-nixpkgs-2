From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vimplugins: update.py supports GitHub Access tokens; add completion-nvim, completion-treesitter
Date: Sun, 05 Jul 2020 09:17:58 +0000
Message-ID: <91656.c653863043@nixpkgs.nixlore.dev>
In-Reply-To: <91656@nixpkgs.nixlore.dev>
References: <91656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91656#issuecomment-653863043
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've rebased this and also made `./update.py` use `GITHUB_API_TOKEN` if defined. This makes updating considerably faster since you have use higher parallelism without 429s.

I think there are more than a few people using neovim 0.5, particularly for the features that these plugins revolve around. It certainly wouldn't be the first unstable thing packaged in nixpkgs, and at least one of them has a tagged release. Hopefully this can be merged. Thanks for considering/reviewing!
