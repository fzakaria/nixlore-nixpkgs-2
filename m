From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs-macport: build on LLVM 14
Date: Sat, 02 Sep 2023 11:05:44 +0000
Message-ID: <252244.c1703802887@nixpkgs.nixlore.dev>
In-Reply-To: <252244@nixpkgs.nixlore.dev>
References: <252244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252244#issuecomment-1703802887
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat note that while the absolute number of packages is great, these packages are emacsPackages which are usually just a handful of elisp files that get AOT compiled in a generic way. They're like vim plugins.

It's not great to have them fail obviously but it's also not like this has caused a wide fall-out like the pure number of packages would suggest. It's all contained in the Emacs ecosystem but, you know, it's the entire Emacs ecosystem that failed and it's huge.

Thanks a bunch for keeping an eye on Hydra and notifying us!

I had assumed at least someone tested this on x86_64-darwin aswell and IIRC I did build it successfully at some point but I'll be more diligent about that next time.

@AndersonTorres I think this is more a case of the issues discussed in https://github.com/NixOS/nixpkgs/issues/242666.
