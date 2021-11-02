From: "mkg20001" <mkg20001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fetchYarnDeps: git fetch not working on specific lockfile
Date: Tue, 02 Nov 2021 10:22:14 +0000
Message-ID: <144200.c957305825@nixpkgs.nixlore.dev>
In-Reply-To: <144200@nixpkgs.nixlore.dev>
References: <144200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144200#issuecomment-957305825
X-GitHub-Login: mkg20001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The magic seems to be here https://github.com/yarnpkg/yarn/tree/master/src/resolvers/exotics

It doesn't seem like a lot so it would be worth implementing it (or possibly just using that code directly)

I'll try git+https patching for now
