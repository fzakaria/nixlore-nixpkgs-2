From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aws-sdk-cpp: nix copy --to s3 is not working with aws-sdk-cpp 1.9.121
Date: Wed, 20 Oct 2021 22:52:36 +0000
Message-ID: <142107.c948095218@nixpkgs.nixlore.dev>
In-Reply-To: <142107@nixpkgs.nixlore.dev>
References: <142107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142107#issuecomment-948095218
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting, and sorry if this broke your workflow. I've bookmarked this issue and I'm going to look into adding an installCheck regression test to ensure s3 stays functional on future updates.
