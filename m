From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkcord4: init at 0.0.6
Date: Fri, 02 Dec 2022 19:07:58 +0000
Message-ID: <200179.c1335691933@nixpkgs.nixlore.dev>
In-Reply-To: <200179@nixpkgs.nixlore.dev>
References: <200179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200179#issuecomment-1335691933
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we need to add `wrapGAppsHook` to `nativeBuildInputs`. Building right now, but the build takes quite a long time and doesn't seem to be parallelized.
