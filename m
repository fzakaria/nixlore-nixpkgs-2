From: "tdolega" <tdolega@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SIGSEGV when trying to open unstable VSCode/VSCodium in conda-shell environment
Date: Fri, 27 Oct 2023 07:17:36 +0000
Message-ID: <198829.c1782420005@nixpkgs.nixlore.dev>
In-Reply-To: <198829@nixpkgs.nixlore.dev>
References: <198829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198829#issuecomment-1782420005
X-GitHub-Login: tdolega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think same thing started happening 2 weeks ago. I have conda from `23.05` and Code from `unstable`. Any tips besides rolling back or not using `unstable`?
```
conda-shell-chrootenv:tsd@desktop-nixos:~$ code .
*** stack smashing detected ***: terminated
Aborted (core dumped)
```
