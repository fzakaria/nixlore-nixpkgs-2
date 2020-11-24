From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gitlab: 13.6.0 -> 13.6.1
Date: Tue, 24 Nov 2020 00:55:08 +0000
Message-ID: <104689.c732512919@nixpkgs.nixlore.dev>
In-Reply-To: <104689@nixpkgs.nixlore.dev>
References: <104689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104689#issuecomment-732512919
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@petabyteboy how did you test this? Did you deploy this anywhere? Did you try opening a MR against a repository?

As far as I can tell, 13.6.0 is missing `gitaly-git2go`, so every MR hangs at "Checking if merge request can be merged…".
