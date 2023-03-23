From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: show supported and requested platforms when check meta fails
Date: Thu, 23 Mar 2023 14:28:32 +0000
Message-ID: <213780.c1481299917@nixpkgs.nixlore.dev>
In-Reply-To: <213780@nixpkgs.nixlore.dev>
References: <213780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213780#issuecomment-1481299917
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The PR seems to break `nixpkgs-review`? Platforms became more complicated after #212939, and we can't do `toString` on patterns.

cc @amjoseph-nixpkgs
