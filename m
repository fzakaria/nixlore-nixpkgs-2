From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: Fix thread cleanup and execute
Date: Sat, 23 Oct 2021 16:49:44 +0000
Message-ID: <142560.c950179841@nixpkgs.nixlore.dev>
In-Reply-To: <142560@nixpkgs.nixlore.dev>
References: <142560@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142560#issuecomment-950179841
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The thing that is blocking the channel is fixed here: #142675, we can refactor `execute()` later.
