From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sdk-cpp: propagate aws-crt-cpp
Date: Wed, 20 Oct 2021 07:36:32 +0000
Message-ID: <142306.c947407167@nixpkgs.nixlore.dev>
In-Reply-To: <142306@nixpkgs.nixlore.dev>
References: <142306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142306#issuecomment-947407167
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No need to address this here, but can you think of an installCheck for nix that will check for AWS support, without needing internet access? I'd like to add the command from the linked issue as a regression test, but it returns an error code regardless of whether AWS is enabled since it needs to access a real bucket.
