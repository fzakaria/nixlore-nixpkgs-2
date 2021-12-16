From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xorg.xorgserver: apply CVE patches
Date: Thu, 16 Dec 2021 21:52:58 +0000
Message-ID: <150742.c996222118@nixpkgs.nixlore.dev>
In-Reply-To: <150742@nixpkgs.nixlore.dev>
References: <150742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150742#issuecomment-996222118
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat I like the idea of supporting it in nixpkgs.  it's a hacky pain in the ass, but it's a pretty cool example of how we can make the most uncooperative software work.  It's also an alternate implementation of opengl/vulkan/etc for some pretty popular hardware, which seems like it could be valuable.

Last time I gave up because it didn't work on any of the LTS kernels, but this one seems to work on 5.10.  WIP here #151019
