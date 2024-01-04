From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-watcher: 0.21.2 -> 0.23.1
Date: Thu, 04 Jan 2024 04:20:17 +0000
Message-ID: <231839.r1803408054@nixpkgs.nixlore.dev>
In-Reply-To: <231839@nixpkgs.nixlore.dev>
References: <231839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231839#pullrequestreview-1803408054
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sounds good to me, we do already build and run those tests, so I think we don't need this one anymore. We lose coverage of `buildBazelPackage` and the version checking logic, but using `bazel-watcher` to test that was always a bit finnicky to begin with.

Reviewed-by: uri-canva <uri-canva@users.noreply.github.com>
