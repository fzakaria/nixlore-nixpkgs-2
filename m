From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gap: 4.11.1 -> 4.12.1
Date: Fri, 23 Sep 2022 14:31:38 +0000
Message-ID: <192548.c1256292517@nixpkgs.nixlore.dev>
In-Reply-To: <192548@nixpkgs.nixlore.dev>
References: <192548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192548#issuecomment-1256292517
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ChrisJefferson The crashes happen during Sage doctesting. The build/test log is at https://logs.nix.ci/logfile/nixos/nixpkgs.192548/d56e9c1c-e4c5-4397-b15d-4135431c6c21, and you can grep for `capture_stdout` to see the backtraces. Note that this is with https://trac.sagemath.org/ticket/34391 applied, which changed how `CloseOutput` is called.
