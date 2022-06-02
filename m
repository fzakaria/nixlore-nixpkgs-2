From: "InternetUnexplorer" <InternetUnexplorer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linuxPackages_zen.kernel: fails to build since update to 5.18.0-zen1
Date: Thu, 02 Jun 2022 19:04:52 +0000
Message-ID: <175879.c1145214031@nixpkgs.nixlore.dev>
In-Reply-To: <175879@nixpkgs.nixlore.dev>
References: <175879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175879#issuecomment-1145214031
X-GitHub-Login: InternetUnexplorer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately 5.18.1 doesn't seem to build either for me. :( Given that the file in question hasn't been touched in months, I'm wondering if this has something to do with the move to C11 for the 5.18 kernel. But that's just a guess.

I can think of two possible quick solutions:
- Include a patch that adds a `/* fall through */` comment
- Ignore that warning everywhere in the kernel
