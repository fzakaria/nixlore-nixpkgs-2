From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.gradio: init at 3.20.1
Date: Sat, 05 Aug 2023 21:27:23 +0000
Message-ID: <241558.c1666612037@nixpkgs.nixlore.dev>
In-Reply-To: <241558@nixpkgs.nixlore.dev>
References: <241558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241558#issuecomment-1666612037
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the formatting issue, and moved the python code to a separate file and added comments and made the code more verbose.

As [elaborate here](https://github.com/NixOS/nixpkgs/pull/241558#discussion_r1285123038) i opt not to turn the python code into a patch.

Of course the build fails, it's staging and the closure is ginormous. When cherry-picked on master it builds fine.
