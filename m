From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] darwin (Big Sur): tbd based stdenv
Date: Tue, 17 Nov 2020 13:03:13 +0000
Message-ID: <98541.c728913064@nixpkgs.nixlore.dev>
In-Reply-To: <98541@nixpkgs.nixlore.dev>
References: <98541@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98541#issuecomment-728913064
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I should add that the same works on arm64, if https://github.com/NixOS/nix/commit/4864df6d6b7f5fc5c0815bf7733c40663ea856d7 is applied. It still goes through rosetta, and build x86_64 code, but works perfectly fine.
