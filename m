From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] go, buildGoModule, buildGoPackage: default to 1.17
Date: Sat, 29 Jan 2022 04:31:22 +0000
Message-ID: <154059.c1024831357@nixpkgs.nixlore.dev>
In-Reply-To: <154059@nixpkgs.nixlore.dev>
References: <154059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154059#issuecomment-1024831357
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm When this PR is merged it'll probably end up breaking some of your bots PRs as the `vendorSha256` hashes won't be valid with the new default `go` version.
