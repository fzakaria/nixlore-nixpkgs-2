From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitea: 1.13.5 -> 1.13.6 + reformatting
Date: Tue, 23 Mar 2021 22:11:03 +0000
Message-ID: <117405.c805300141@nixpkgs.nixlore.dev>
In-Reply-To: <117405@nixpkgs.nixlore.dev>
References: <117405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117405#issuecomment-805300141
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Welp, @Ma27 was correct, just taking the repo breaks the webUI. Someone :tm: should probably add that as a test case.

Changed back to fetchurl-ing the release archive and added a comment for clarification.
