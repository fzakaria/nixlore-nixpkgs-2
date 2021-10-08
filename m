From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yarn2nix: handle codeload.github.com uris in IFD mode
Date: Fri, 08 Oct 2021 11:56:12 +0000
Message-ID: <136922.c938582829@nixpkgs.nixlore.dev>
In-Reply-To: <136922@nixpkgs.nixlore.dev>
References: <136922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136922#issuecomment-938582829
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I checked that the current case is that the codeload dependencies get generated as fetchurl.
I couldn't test since building `git` hangs forever on my machine. Code looks good though. Feel free to merge whenever.
