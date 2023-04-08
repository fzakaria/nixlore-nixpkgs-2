From: "yashlala" <yashlala@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: chromium 111+ builds crashy under sway with output scale != 1
Date: Sat, 08 Apr 2023 19:04:12 +0000
Message-ID: <225277.c1500957097@nixpkgs.nixlore.dev>
In-Reply-To: <225277@nixpkgs.nixlore.dev>
References: <225277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225277#issuecomment-1500957097
X-GitHub-Login: yashlala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found the issue you filed upstream. I'm having the same issue on Arch Linux, with the same chromium versions, on an Intel gen7 CPU+GPU. I also couldn't reproduce this with the latest official chromium build. 

I recognize this is the NixOS bug tracker; just thought I'd provide the [backtraces and about:gpu](https://gist.github.com/yashlala/ba6654c6c6144e92c2577abc13dac754) on my end, in case the issues are related.
