From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nyxt: 2020-10-23 -> 2021-03-27
Date: Tue, 30 Mar 2021 15:07:49 +0000
Message-ID: <117902.c810339797@nixpkgs.nixlore.dev>
In-Reply-To: <117902@nixpkgs.nixlore.dev>
References: <117902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117902#issuecomment-810339797
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Thanks a lot, it's fantastic to see Nyxt in Nix again! :D

Well, Nyxt _was_ there, just too out of date (although still less out of date than the upstream release, so yeah)

>Note: Osicat should no longer be necessary if you build Nyxt with SBCL.

I noticed that #- but decided to just keep it in (maybe it even works with CCL? I haven't tried)

Given the huge WebKit FFI-dependency, minor stuff like osicat does not look like worth optimising, especially with subsystem dependency lists hidden deeper inside etc.
