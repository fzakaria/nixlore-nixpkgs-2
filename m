From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf3_21: 3.21.2 -> 21.5, update versioning scheme
Date: Tue, 27 Sep 2022 05:56:36 +0000
Message-ID: <191207.c1259014982@nixpkgs.nixlore.dev>
In-Reply-To: <191207@nixpkgs.nixlore.dev>
References: <191207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191207#issuecomment-1259014982
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI, it's these lines that cause this to happen: https://github.com/NixOS/nixpkgs/blob/e2420ef939f2a5b83db62f837ca299ece557f60c/pkgs/development/libraries/protobuf/generic-v3-cmake.nix#L59-L65

Maybe still using the minor version in the name would be good? Otherwise those lines should probably be changed to support both.
