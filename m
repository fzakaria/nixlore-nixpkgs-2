From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_{10,11}.compiler-rt: restrict build to current arch
Date: Fri, 19 Mar 2021 15:01:36 +0000
Message-ID: <116833.c802897525@nixpkgs.nixlore.dev>
In-Reply-To: <116833@nixpkgs.nixlore.dev>
References: <116833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116833#issuecomment-802897525
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like this change. If we ever want to support multi-arch stuff, I would make cc-wrapper more clever by e.g. only adding an `-arch` if none is passed, not reverting those commits :).
