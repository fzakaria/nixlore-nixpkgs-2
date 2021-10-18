From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aws-sdk-cpp: nix copy --to s3 is not working with aws-sdk-cpp 1.9.121
Date: Mon, 18 Oct 2021 19:34:56 +0000
Message-ID: <142107.c946100283@nixpkgs.nixlore.dev>
In-Reply-To: <142107@nixpkgs.nixlore.dev>
References: <142107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142107#issuecomment-946100283
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected to https://github.com/awslabs/aws-sdk-cpp/commit/cd509e997bb49811517381d941e2ab57d81f9067, but unfortunately the commit is very large so I don't see an obvious cause. Maybe it's best to take this upstream to the Nix repo now.
