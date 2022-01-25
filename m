From: "marijanp" <marijanp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] [WIP]: nixosTests.nixos-test-driver
Date: Tue, 25 Jan 2022 11:07:03 +0000
Message-ID: <154168.r862106545@nixpkgs.nixlore.dev>
In-Reply-To: <154168@nixpkgs.nixlore.dev>
References: <154168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154168#pullrequestreview-862106545
X-GitHub-Login: marijanp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I reviewed parts of this PR now and it seems to me that you made a lot of changes which are not directly related to adding test-driver tests or collecting coverage data. (Correct me if I'm wrong)
A lot of these changes/ refactorings are desireable, and they might fix some bugs/ issues you uncovered with the new tests. These changes should definetly be in this PR.
But we should get rid of all other changes/refactorings and put them in a subsequent PR. So we can focus on the essence of introducing tests for the test-driver, making the review process a lot easier and I'm sure we will be able to get this merged pretty fast.
