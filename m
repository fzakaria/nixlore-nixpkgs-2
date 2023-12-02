From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [DRAFT] nocodb: init at 0.84.1
Date: Sat, 02 Dec 2023 18:04:12 +0000
Message-ID: <153749.c1837217692@nixpkgs.nixlore.dev>
In-Reply-To: <153749@nixpkgs.nixlore.dev>
References: <153749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153749#issuecomment-1837217692
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It should be an extra package using buildNpmPackage if possible. Generating nodePackages is a terrible task because it is so big, takes forever and has no caching or parallism.
