From: "bertof" <bertof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ndn-tools: init at 0.7.1
Date: Mon, 08 Nov 2021 16:28:35 +0000
Message-ID: <144012.c963332146@nixpkgs.nixlore.dev>
In-Reply-To: <144012@nixpkgs.nixlore.dev>
References: <144012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144012#issuecomment-963332146
X-GitHub-Login: bertof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I got the tests working: only the NFD package ones may actually fail, while the ones in this derivation are sound.
I rebuilt it locally and it's all working.
I checked about the documentation: ./waf docs would build the API documentation with doxygen, but it's generally not needed and is not called by wafHook. On the other end, if sphinx is present waf will build the manpages, so that should be included.
I also cleaned up a bit the derivation.
