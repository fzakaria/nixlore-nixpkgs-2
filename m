From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools: Implement merging of image tarballs
Date: Thu, 01 Apr 2021 20:12:34 +0000
Message-ID: <118018.c812145376@nixpkgs.nixlore.dev>
In-Reply-To: <118018@nixpkgs.nixlore.dev>
References: <118018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118018#issuecomment-812145376
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What did you imagine the multi-arch image scenario looking like?

The way I understood it was that the runtime would simply ignore the images with incompatible arch. That way a tarball with multiple images will have the desired behavior, despite having 'duplicate' images when only considering the name and tag.
I haven't fully read up on this though, so I may be wrong.
