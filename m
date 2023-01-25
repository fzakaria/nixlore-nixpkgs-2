From: "Jaculabilis" <Jaculabilis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/nebula: don't run as root; add relay support
Date: Wed, 25 Jan 2023 02:52:38 +0000
Message-ID: <208189.r1268650704@nixpkgs.nixlore.dev>
In-Reply-To: <208189@nixpkgs.nixlore.dev>
References: <208189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208189#pullrequestreview-1268650704
X-GitHub-Login: Jaculabilis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Unrelated to the changes, there's a typo in the test script on L221

> Create keys for node4's nebula service and test that it does not come up.

should be `node5`

Also, reading back over this test so long after writing it, it is not very easy to understand why particular assertions should succeed or fail. I wonder if we should have given the nodes more descriptive names than `nodeN`, or maybe documented next to their config what their general place in the network will be. Either that, or the test script comments could be expanded to explain _why_ the assertion should fail or still succeed, which doubles as a record of which features of Nebula the test exercises.

Reviewed-by: Jaculabilis <Jaculabilis@users.noreply.github.com>
