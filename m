From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] manim: remove old manim(lib) package and init at 0.15.2
Date: Tue, 24 May 2022 20:50:22 +0000
Message-ID: <120479.c1136418213@nixpkgs.nixlore.dev>
In-Reply-To: <120479@nixpkgs.nixlore.dev>
References: <120479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120479#issuecomment-1136418213
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you're right, the nixpkgs-review shell has both Python 3.9 and 3.10 and that causes problems. https://github.com/NixOS/nixpkgs/pull/150972#issuecomment-1029543308 provides a good description of the problem. You can test the manim binary by passing `-p manim` to nixpkgs-review.
