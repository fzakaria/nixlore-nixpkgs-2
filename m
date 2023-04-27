From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SIGSEGV in digiKam 7.9.0
Date: Thu, 27 Apr 2023 15:44:26 +0000
Message-ID: <228380.c1525928990@nixpkgs.nixlore.dev>
In-Reply-To: <228380@nixpkgs.nixlore.dev>
References: <228380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228380#issuecomment-1525928990
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can reproduce issue on current staging-next
> 
> ```
> digikam --version                                                  Wed 26 Apr 2023 03:30:30 PM CST
> digikam 7.9.0
> fish: Job 1, 'digikam --version' terminated by signal SIGSEGV (Address boundary error)
> ```
> 
> However application launches and runs correctly. :O

What do you mean by correctly? Mine still launches and runs, but spits a SIGSEGV on quit, and sometimes crashes (when saving face tags as mentioned)
