From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onlyoffice-documentserver: 7.2.2 -> 7.3.0
Date: Tue, 14 Feb 2023 15:01:34 +0000
Message-ID: <214025.c1429886805@nixpkgs.nixlore.dev>
In-Reply-To: <214025@nixpkgs.nixlore.dev>
References: <214025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214025#issuecomment-1429886805
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not monitoring issues and usually would not open one in nixpkgs. If you open an issue and want that I see it, then you need to ping me.

Most errors I have seen so far are rooted that upstream assumes to run in their docker container, has usually very bad error handling especially around missing headers and that we cannot elfpatch the binaries.
