From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cudatoolkit: 10.2 -> 11.5
Date: Tue, 05 Apr 2022 21:01:13 +0000
Message-ID: <167250.c1089342932@nixpkgs.nixlore.dev>
In-Reply-To: <167250@nixpkgs.nixlore.dev>
References: <167250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167250#issuecomment-1089342932
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Will merging this cause us merge conflict headaches with https://github.com/NixOS/nixpkgs/pull/167016?

I've tried rebasing the redist PR on top of this one: I just had to drop the parameters in the call to pytorch and some minor stuff in mxnet. And a few more changes related to staging merging into master. Waiting for the checks to run. Here's the branch: https://github.com/SomeoneSerge/nixpkgs/tree/cudatoolkit-redist-on-11
