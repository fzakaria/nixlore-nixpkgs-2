From: "cmoog" <cmoog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-runner: fix package layout and script patches
Date: Mon, 15 Aug 2022 02:08:33 +0000
Message-ID: <186325.c1214535615@nixpkgs.nixlore.dev>
In-Reply-To: <186325@nixpkgs.nixlore.dev>
References: <186325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186325#issuecomment-1214535615
X-GitHub-Login: cmoog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I undid the change that broke compatibility with the NixOS service module. I've verified that a basic usage of the service module now works again on `x86_64-linux`.
