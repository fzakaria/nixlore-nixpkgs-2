From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] elmPackages.elm-format: build using hspec-tasty 1.1.6, hspec-golden 0.1.0.3
Date: Thu, 07 Apr 2022 16:53:24 +0000
Message-ID: <167642.c1091979785@nixpkgs.nixlore.dev>
In-Reply-To: <167642@nixpkgs.nixlore.dev>
References: <167642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167642#issuecomment-1091979785
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maralorn I don't think we should put more burden on haskell maintainers. We can take care of breakages if they occur.

It also seems changes in this PR are related to fixes to 4 packages in total. Commit message will need to change. Anyway more important question for me is if we should be putting elm specific overrides into Haskell set in first place. We can do all of this in `elmPackages` scope.
