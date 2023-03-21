From: "sdedovic" <sdedovic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] or-tools: add darwin support
Date: Tue, 21 Mar 2023 00:57:02 +0000
Message-ID: <201136.c1477141266@nixpkgs.nixlore.dev>
In-Reply-To: <201136@nixpkgs.nixlore.dev>
References: <201136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201136#issuecomment-1477141266
X-GitHub-Login: sdedovic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Atemu @wegank please see my latest commit

The `checkPhase` was an issue because it could `pip install` from PyPi a newer version instead of the local one. I believe this is fixed in or-tools 9.5 or 9.6, so I have backported the patch. This has successfully built on my M1 mac.
