From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] dotnet: fix some problems with nuget-to-nix and make it deterministic
Date: Sun, 02 Oct 2022 18:57:17 +0000
Message-ID: <193033.c1264710206@nixpkgs.nixlore.dev>
In-Reply-To: <193033@nixpkgs.nixlore.dev>
References: <193033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193033#issuecomment-1264710206
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also prefer for the [`nuget-to-nix: find sources deterministically`](https://github.com/NixOS/nixpkgs/pull/193033/commits/ad152338af6b4161f389e3dc21f8bceb4d8e3125) commit to only contain changes to `nuget-to-nix` itself, the regenerating of lockfiles should be done seperately.
