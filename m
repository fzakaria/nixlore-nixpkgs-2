From: "tpwrules" <tpwrules@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Bootstrap Reform and aarch64-linux's GCC Upgrade
Date: Thu, 12 Jan 2023 02:39:19 +0000
Message-ID: <208412.c1379738948@nixpkgs.nixlore.dev>
In-Reply-To: <208412@nixpkgs.nixlore.dev>
References: <208412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208412#issuecomment-1379738948
X-GitHub-Login: tpwrules
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to come up with a proof of concept of option 2 [here](https://github.com/tpwrules/nixpkgs/compare/d4513957f671620cbc768cd2b823139f105921e3...tpwrules:nixpkgs:c9d529c0c6e0e145a71f5b84f00ca543aec62517?expand=1). Too janky and unknown to be a PR yet, but it does fix the two identified symptoms. Worth noting that guix does this same thing, but [patches GCC](https://github.com/guix-mirror/guix/blob/5e4ec8218142eee8e6e148e787381a5ef891c5b1/gnu/packages/gcc.scm#L243) instead of using a wrapper.
