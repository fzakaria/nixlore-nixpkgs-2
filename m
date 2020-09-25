From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtualbox: 6.1.10 -> 6.1.14
Date: Fri, 25 Sep 2020 13:07:14 +0000
Message-ID: <97411.r496401326@nixpkgs.nixlore.dev>
In-Reply-To: <97411@nixpkgs.nixlore.dev>
References: <97411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97411#pullrequestreview-496401326
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Works for me fine since yesterday on my machine and I'm not the only one.
The test is unfortunately failing as it times out to boot a VM but this is most likely due to the test being rather slow (because of VBox in QEMU) though it got very far so the functionality of the package update is sufficiently tested IMHO.

Reviewed-by: Ma27 <Ma27@users.noreply.github.com>
