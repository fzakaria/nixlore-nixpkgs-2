From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/37] Support more FUSE packages on Darwin
Date: Mon, 12 Apr 2021 16:49:09 +0000
Message-ID: <118269.c817964956@nixpkgs.nixlore.dev>
In-Reply-To: <118269@nixpkgs.nixlore.dev>
References: <118269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118269#issuecomment-817964956
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The securefs breakage seems to have been  caused by the switch from an in-tree patch to `fetchPatch` from the upstream PR. I forgot some parts of the PR didn't apply to the current release.

It's fixed now.
