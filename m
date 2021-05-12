From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netlify-cli: fix build
Date: Wed, 12 May 2021 18:16:25 +0000
Message-ID: <122498.r658231471@nixpkgs.nixlore.dev>
In-Reply-To: <122498@nixpkgs.nixlore.dev>
References: <122498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122498#pullrequestreview-658231471
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is missing the `fetchFromGitHub` argument at the top of the file. Otherwise this looks okay and the result works.
