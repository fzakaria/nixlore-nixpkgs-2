From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zrythm: 1.0.0-beta.4.9.1 -> 1.0.0-beta.4.12.5
Date: Thu, 07 Sep 2023 20:30:53 +0000
Message-ID: <253765.c1710733460@nixpkgs.nixlore.dev>
In-Reply-To: <253765@nixpkgs.nixlore.dev>
References: <253765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253765#issuecomment-1710733460
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This command builds the packages affected by this pull request and opens a shell that has them available. Then you can run and test them. You have to run it inside a local checkout of nixpkgs.

`nix-shell -p nixpkgs-review --run "nixpkgs-review pr 253765"`

Optionally, you can setup a github token to post the build result as a comment to the pull request using `--post-result`.

https://github.com/Mic92/nixpkgs-review#github-api-token
