From: "mgttlinger" <mgttlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inboxer: 1.2.1 -> 1.2.3
Date: Tue, 01 Dec 2020 08:38:09 +0000
Message-ID: <105507.c736313432@nixpkgs.nixlore.dev>
In-Reply-To: <105507@nixpkgs.nixlore.dev>
References: <105507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105507#issuecomment-736313432
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 This should not have been merged. The package is broken as runtime dependencies are missing and this commit doesn't fix it. I fixed it in #104183 which supersedes this PR similar to the closed duplicates #103878 and #104994. 

It was decided that the package should be removed completely.
