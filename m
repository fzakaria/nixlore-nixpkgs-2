From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell-language-sever fails to build on nixos-unstable because hls-class-plugin fails to build
Date: Tue, 15 Mar 2022 20:55:45 +0000
Message-ID: <164315.c1068465091@nixpkgs.nixlore.dev>
In-Reply-To: <164315@nixpkgs.nixlore.dev>
References: <164315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164315#issuecomment-1068465091
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, bummer.

This is caused by a flaky test, which didn‘t occur on merge. I have since adopted the policy of disabling those flaky tests and this one is already disabled on our haskell-updates branch.

I will restart the test and hope that we have more luck this time.

Build is running here https://hydra.nixos.org/build/169229557
