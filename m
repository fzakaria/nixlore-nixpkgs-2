From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: aws-sdk-cpp: nix copy --to s3 is not working with aws-sdk-cpp 1.9.121
Date: Mon, 18 Oct 2021 18:03:45 +0000
Message-ID: <142107.c946028115@nixpkgs.nixlore.dev>
In-Reply-To: <142107@nixpkgs.nixlore.dev>
References: <142107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142107#issuecomment-946028115
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No you're correct to open this here, this is a good place to start. I'll try to bisect further to see which aws-sdk-cpp commit broke this functionality, hopefully that will tell us more about how to proceed.
