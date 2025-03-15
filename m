From: "dwt" <dwt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve logging when running fetchUrl
Date: Sat, 15 Mar 2025 09:16:57 +0000
Message-ID: <156930.c2726370495@nixpkgs.nixlore.dev>
In-Reply-To: <156930@nixpkgs.nixlore.dev>
References: <156930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156930#issuecomment-2726370495
X-GitHub-Login: dwt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was some discussion at [Lix#737](https://git.lix.systems/lix-project/lix/issues/737) about this, and to me the consensus was, that the easiest way to achieve this would be to periodically (once a second) print a status report in the build log.

There are options to drive the download status bar of nix/lix, but they require some ID (not sure what exactly that is) that is supposedly hard to impossible to generate in a sandbox and would have o be handed in.
