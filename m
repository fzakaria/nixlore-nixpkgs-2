From: "hellwolf" <hellwolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] owncloud-client: 4.2.0 -> 5.0.0
Date: Tue, 17 Oct 2023 08:00:05 +0000
Message-ID: <259634.c1765877690@nixpkgs.nixlore.dev>
In-Reply-To: <259634@nixpkgs.nixlore.dev>
References: <259634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259634#issuecomment-1765877690
X-GitHub-Login: hellwolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seeking some clarification re "internal libraries" from more people.

By internal library, I mean the libraries that for all its intended purpose and likelihood, only the said package will be using them.

In case of this package, there are two of them: 

1. pkgs/applications/networking/owncloud-client/kdsingleapplication.nix
2. pkgs/applications/networking/owncloud-client/libre-graph-api-cpp-qt-client.nix
