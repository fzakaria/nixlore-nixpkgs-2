From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] [RFC 140] Simple package paths, part 1b: Enabling the directory structure
Date: Tue, 18 Jul 2023 18:36:04 +0000
Message-ID: <237439.c1640747970@nixpkgs.nixlore.dev>
In-Reply-To: <237439@nixpkgs.nixlore.dev>
References: <237439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237439#issuecomment-1640747970
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even assuming nix does this (keeps the source file in memory forever)

Please don't write about false assumptions, and let's stop speculating. I don't think the difference would be significant compared to the human cost of maintaining the list, at least for the time being.

If you can come up with an objectively faster and/or more memory efficient method, we can consider that separately. For now the goal is to implement the RFC, and ~10 ms or ~4 MB are not blocking issues.
