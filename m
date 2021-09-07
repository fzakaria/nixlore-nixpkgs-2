From: "jakubgs" <jakubgs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cocoapods broken due to wrong platform
Date: Tue, 07 Sep 2021 10:31:53 +0000
Message-ID: <136971.c914190464@nixpkgs.nixlore.dev>
In-Reply-To: <136971@nixpkgs.nixlore.dev>
References: <136971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136971#issuecomment-914190464
X-GitHub-Login: jakubgs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can see that this change happened in:
https://github.com/NixOS/nixpkgs/pull/134396/files#diff-813c447b2dae3c70a7501b406a225770f8ab51a567475683d82830db9048cfeaL86-L87
Where the allowed platform went from `ruby` to `arm64-darwin-20`, which is broken on any other platform.
