From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix docker tools nix symlinks
Date: Wed, 24 Jun 2020 22:03:20 +0000
Message-ID: <91085.c649097017@nixpkgs.nixlore.dev>
In-Reply-To: <91085@nixpkgs.nixlore.dev>
References: <91085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91085#issuecomment-649097017
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To provide some context, this was caused by https://github.com/hercules-ci/nixpkgs/commit/886c92332c8c9ecf62de9ab12789a6c4ee5207fc which seems to be a port of the idea of https://github.com/NixOS/nixpkgs/pull/58431/files.
Ultimately this is a fix for a fix https://github.com/NixOS/nixpkgs/pull/75911/files. Replacement of this code by https://github.com/NixOS/nixpkgs/pull/91084 seems like a good way forward. (Interesting coincidence that it's exactly the PR _before_ this one...)
