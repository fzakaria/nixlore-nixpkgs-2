From: "cmacrae" <cmacrae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build darwin packages depending on SkyLight private framework on Big Sur
Date: Mon, 24 May 2021 08:14:39 +0000
Message-ID: <105964.c846865633@nixpkgs.nixlore.dev>
In-Reply-To: <105964@nixpkgs.nixlore.dev>
References: <105964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105964#issuecomment-846865633
X-GitHub-Login: cmacrae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@moinessim I submitted a fix for providing SkyLight framework outputs to nixpkgs a while back: https://github.com/NixOS/nixpkgs/pull/117780

So, they are being generated. The absence of SkyLight outputs is not the issue here - yabai uses symbols not available in nixpkgs apple-sdk version.  

See this comment for some more context:
https://github.com/NixOS/nixpkgs/pull/108861#issuecomment-832110467

If you look at the comments above, there's a provided overlay to grab the binary as a workaround, if you want to run more recent versions of yabai
