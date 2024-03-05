From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackass: init at v0.2.3
Date: Tue, 05 Mar 2024 15:05:43 +0000
Message-ID: <241989.c1978984570@nixpkgs.nixlore.dev>
In-Reply-To: <241989@nixpkgs.nixlore.dev>
References: <241989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241989#issuecomment-1978984570
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@PowerUser64 is it working also without the proprietary vst? If so, you can maybe create two packages like we do for bespokesynth, one fully open source and one that is not. The most elegant solution in that case to keep `by-name` seems to do what this post suggests: https://discourse.nixos.org/t/how-to-deal-with-two-versions-of-a-package-in-by-name/40841/6?u=tobiasbora
