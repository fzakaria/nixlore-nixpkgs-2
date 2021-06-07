From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `pkexec` always fails (exit code 127)
Date: Mon, 07 Jun 2021 16:27:54 +0000
Message-ID: <126026.c856083601@nixpkgs.nixlore.dev>
In-Reply-To: <126026@nixpkgs.nixlore.dev>
References: <126026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126026#issuecomment-856083601
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to fix this issue by unsetting `SHELL`, and running `pkexec` from `/run/wrappers/bin/pkexec`.

Now, I'm stuck at https://github.com/NixOS/nixpkgs/issues/18012. When manually following the steps specified in that issue, i can get the program to function just fine. However, I'm unsure how to do this from inside a derivation, without opening seperate terminals and such. 

Do you have an idea on how to fix this?
