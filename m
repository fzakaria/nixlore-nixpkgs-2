From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use conditionals for all architecture dependent initrd modules
Date: Wed, 13 Jan 2021 14:53:45 +0000
Message-ID: <109280.c759500131@nixpkgs.nixlore.dev>
In-Reply-To: <109280@nixpkgs.nixlore.dev>
References: <109280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109280#issuecomment-759500131
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So a quick way to find places where issues will pop up, is to look at previously successfully builds (The log of `modules-shrunk.drv`). Every `FATAL` error message from modinfo in these logs corresponds to a missing module, that will now cause the build to abort.
