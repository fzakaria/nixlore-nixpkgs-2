From: "yayayayaka" <yayayayaka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/gitlab: Add additional test cases
Date: Thu, 14 Apr 2022 11:18:44 +0000
Message-ID: <167223.r942142064@nixpkgs.nixlore.dev>
In-Reply-To: <167223@nixpkgs.nixlore.dev>
References: <167223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167223#pullrequestreview-942142064
X-GitHub-Login: yayayayaka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just discovered the `wait_until_succeeds` function.

In my test I had included delays all over the place because Gitlab's processing of requests is too slow to catch up. Marking as draft again to make some refactoring.
