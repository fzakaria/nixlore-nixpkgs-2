From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: photoview
Date: Tue, 21 Feb 2023 07:25:59 +0000
Message-ID: <217236.c1437972978@nixpkgs.nixlore.dev>
In-Reply-To: <217236@nixpkgs.nixlore.dev>
References: <217236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217236#issuecomment-1437972978
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Skallwar The current `buildNpmPackage` implementation has a bug - that's the reason for the `ENOTCACHED` error. 

@winterqt has a WIP fix for that.
