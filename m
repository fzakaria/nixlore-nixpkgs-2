From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: Add patch for db_key_base length bug, fix descriptions
Date: Mon, 15 Feb 2021 14:25:17 +0000
Message-ID: <113201.c779255601@nixpkgs.nixlore.dev>
In-Reply-To: <113201@nixpkgs.nixlore.dev>
References: <113201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113201#issuecomment-779255601
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like @r-rmcgibbo because of "`failed building of '/nix/store/3vc284hmjpiz9iynvyzv7lj94x33mryy-gitlab-assets-13.7.4.drv' timed out after 300 seconds of silence`". I put that 5 minute-without-log-output timeout into the builder just to prevent some obvious hangs, but perhaps that timeout is too aggressive.
