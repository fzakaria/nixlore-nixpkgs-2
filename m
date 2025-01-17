From: "fangjunzhou" <fangjunzhou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lldb: unable to find support binaries directory on darwin
Date: Fri, 17 Jan 2025 21:30:13 +0000
Message-ID: <252838.c2599248406@nixpkgs.nixlore.dev>
In-Reply-To: <252838@nixpkgs.nixlore.dev>
References: <252838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252838#issuecomment-2599248406
X-GitHub-Login: fangjunzhou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@antoineco I was trying to use lldb yesterday and I've also came into the same problem. More strangely, I was using this reverted commit previously: https://github.com/NixOS/nixpkgs/pull/309165 for my nixvim dap, and it also stopped working. The last time I use it was a couple month ago. I'm not sure how this could happen as the nix configuration is declarative. I suspect the lldb artifact being used to build nix lldb is changed somehow? Or it could also be a compatibility issue with the new MacOS system as I've upgraded my system several times during this period.

@reckenrode I aslo want to double check if it's still working on your side.
