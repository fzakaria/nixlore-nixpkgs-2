From: "spease" <spease@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cxxopts: fix darwin build
Date: Thu, 13 May 2021 14:44:46 +0000
Message-ID: <122800.c840610007@nixpkgs.nixlore.dev>
In-Reply-To: <122800@nixpkgs.nixlore.dev>
References: <122800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122800#issuecomment-840610007
X-GitHub-Login: spease
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might be able to get rid of the error by setting cmake flag CXXOPTS_BUILD_EXAMPLES to OFF to not build the example code. This should probably have been done anyway.

Also, the pname warning was another error on my part.

I don’t understand where the build directory already existing error is coming from that is prompting this change?
