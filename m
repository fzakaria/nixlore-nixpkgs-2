From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] transmission_4: init at 4.0.3
Date: Fri, 10 Feb 2023 13:36:54 +0000
Message-ID: <215316.c1425822977@nixpkgs.nixlore.dev>
In-Reply-To: <215316@nixpkgs.nixlore.dev>
References: <215316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215316#issuecomment-1425822977
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mlyxshi

> According to [Building-Transmission](https://github.com/transmission/transmission/blob/main/docs/Building-Transmission.md), I think we can use `fetchSubmodules` to fetch third-party dependencies so that we don't need to keep track of them in Nixpkgs. 

We prefer not using vendored libraries whenever possible, and since things work fine with our versions, I don't see why we should change that all of a sudden.

> I only use `transmission-daemon`, `transmission-remote`, and `web html`, https://github.com/mlyxshi/flake/blob/main/pkgs/transmission/default.nix

Is there something you forgot to say here? (I ask because I don't see its relevance, and want to make sure this bump doesn't regress anything.)
