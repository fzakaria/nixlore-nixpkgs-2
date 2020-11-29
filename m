From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRubyGem: fix to support bundler install --redownload
Date: Sun, 29 Nov 2020 04:42:36 +0000
Message-ID: <104977.c735342615@nixpkgs.nixlore.dev>
In-Reply-To: <104977@nixpkgs.nixlore.dev>
References: <104977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104977#issuecomment-735342615
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zimbatm  -- I can add a flag. 
I feel inclined to make the case that the flag however should default to "yes".
The original comments and goal of _buildRubyGem_ is to build the gems in a way that is consistent with Bundler.
Having it default yes aligns closer to that goal.
