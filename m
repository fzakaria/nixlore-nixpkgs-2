From: "monomadic" <monomadic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode-extensions.vadimcn.vscode-lldb: init at 1.5.3
Date: Sun, 28 Jun 2020 14:41:19 +0000
Message-ID: <91250.c650771623@nixpkgs.nixlore.dev>
In-Reply-To: <91250@nixpkgs.nixlore.dev>
References: <91250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91250#issuecomment-650771623
X-GitHub-Login: monomadic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd love for this to be merged - for others who can't wait, I suggest downloading the full vsix manually from the the owners github https://github.com/vadimcn/vscode-lldb/releases

and installing it from command line. you'll have to manually patch the executables inside the extension with `patchelf` and link to the python 3.5 lib manually in your vscode settings.

But I'm guessing this PR would negate the need for all of that!
