From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/20] python3Packages.tensorflow: 2.4.2 -> 2.6.0
Date: Thu, 09 Sep 2021 01:49:07 +0000
Message-ID: <137069.c915695241@nixpkgs.nixlore.dev>
In-Reply-To: <137069@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069#issuecomment-915695241
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, I managed to fix the tensorflowWithCuda build in https://github.com/samuela/nixpkgs/commit/d4d40f67d504c752006cbd061a336d772e7a80c7. The trickiness here is that there's a patchelf bug we have to workaround. See https://github.com/NixOS/patchelf/pull/256 for more info.

Now that everything is building this PR is ready for review!
