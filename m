From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zziplib: convert back to autotools build
Date: Sun, 21 Jun 2020 23:40:16 +0000
Message-ID: <91260.c647196866@nixpkgs.nixlore.dev>
In-Reply-To: <91260@nixpkgs.nixlore.dev>
References: <91260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91260#issuecomment-647196866
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we should be working around bugs in the cmake build for the current release branch of zziplib. It would be much simpler to just stick with autotools build that is working now. We could add `zziplib_unstable` to work with cmake.
