From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `aws-sdk-cpp` build failure on x86_64-linux as of `3fedfb5f`
Date: Tue, 19 Apr 2022 04:35:14 +0000
Message-ID: <169247.c1102003945@nixpkgs.nixlore.dev>
In-Reply-To: <169247@nixpkgs.nixlore.dev>
References: <169247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169247#issuecomment-1102003945
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are commits between the release on nixpkgs (1.9.150) and the latest release (1.9.238) that fixes gcc11 / c++17 issues.

https://github.com/aws/aws-sdk-cpp/compare/1.9.150...1.9.238 :

- https://github.com/aws/aws-sdk-cpp/commit/5b1e5d842d4ea32c5a0005dcde339b57b316102b
- https://github.com/aws/aws-sdk-cpp/commit/7d7046861163a290f8022db31f6bede297d82107

Testing building latest release; if it isn't something that can be considered (incompatibilities?) then adding them as patches should work.
