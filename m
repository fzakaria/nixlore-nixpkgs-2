From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phpExtensions.dom: fix build
Date: Sun, 23 May 2021 21:22:50 +0000
Message-ID: <124193.c846626283@nixpkgs.nixlore.dev>
In-Reply-To: <124193@nixpkgs.nixlore.dev>
References: <124193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124193#issuecomment-846626283
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for looking into this. I’m a little worried the URL is unstable, because it’s a commit on my fork. If upstream does not merge it as-is, I may break it in the future.

I noticed it is only upstream `master` that results in incompatible patches. Once upstream fixes it in 7.4 or 8.0, those commits should apply cleanly to either version.
