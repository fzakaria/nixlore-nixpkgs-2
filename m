From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tests.trivial is always a changed path
Date: Tue, 18 May 2021 23:08:50 +0000
Message-ID: <123572.c843625166@nixpkgs.nixlore.dev>
In-Reply-To: <123572@nixpkgs.nixlore.dev>
References: <123572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123572#issuecomment-843625166
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Profpatsch `pkgs.path` is the whole Nixpkgs source tree, which kinda always changes. Here's a solution #123597. Not pretty but still quick to run outside the sandbox and solves this issue.
