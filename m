From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchNodeModules: init
Date: Sat, 03 Sep 2022 02:31:05 +0000
Message-ID: <128749.c1236029780@nixpkgs.nixlore.dev>
In-Reply-To: <128749@nixpkgs.nixlore.dev>
References: <128749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128749#issuecomment-1236029780
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi all.

Over the past week or so, I've been working on a solution to this issue. (I actually didn't even know this PR was a thing before starting work on mine, until someone told me about it.)

It populates a cache directory to avoid the issue of different hashes occurring across platforms, and because of its superior reproducibility, is most likely the better solution to push forward.

There are more details in #189539 if you're interested in taking a look -- I welcome any and all comments/suggestions.
