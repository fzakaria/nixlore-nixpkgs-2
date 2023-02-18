From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libdeflate: 1.8 -> 1.17
Date: Sat, 18 Feb 2023 12:14:57 +0000
Message-ID: <216181.c1435656646@nixpkgs.nixlore.dev>
In-Reply-To: <216181@nixpkgs.nixlore.dev>
References: <216181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216181#issuecomment-1435656646
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat the callPackage for it needs to use `darwin.apple_sdk_11_0.callPackage` now. It's a trivial fix. I'll do that tomorrow(-ish) unless someone gets there first. (Feel free)
