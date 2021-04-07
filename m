From: "considerate" <considerate@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools: Implement merging of image tarballs
Date: Wed, 07 Apr 2021 14:22:58 +0000
Message-ID: <118018.c814956692@nixpkgs.nixlore.dev>
In-Reply-To: <118018@nixpkgs.nixlore.dev>
References: <118018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118018#issuecomment-814956692
X-GitHub-Login: considerate
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also I noticed that the fakeroot layered image didn't have a `repositories` file so I updated the `mergeImages` script to only merge repositories from tarballs that contain that file (likewise for the manifest.json file) (b2aa1f9d7a4f5474ce53cd4ce697a8d1abecc32b).
