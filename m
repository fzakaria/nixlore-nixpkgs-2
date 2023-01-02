From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add a patch to allow `true-name` to build with current template-haskell.
Date: Mon, 02 Jan 2023 01:02:24 +0000
Message-ID: <208428.c1368587005@nixpkgs.nixlore.dev>
In-Reply-To: <208428@nixpkgs.nixlore.dev>
References: <208428@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208428#issuecomment-1368587005
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, this looks good!

One more quick thing though.  Commit messages in Nixpkgs are supposed to have a specific format:

https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md

So the commit in this PR should maybe look like:

```
haskellPackages.true-name: Add a patch to allow building with current template-haskell
```

Other than that, this looks good.  Sorry for the back-and-forth!
