From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: SIGSEGV in digiKam 7.9.0
Date: Fri, 28 Apr 2023 08:46:41 +0000
Message-ID: <228380.c1527205473@nixpkgs.nixlore.dev>
In-Reply-To: <228380@nixpkgs.nixlore.dev>
References: <228380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228380#issuecomment-1527205473
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Even after upgrade the issue remains.
> 
> ```
> digikam --version                                                               984ms  Wed 26 Apr 2023 03:52:09 PM CST
> digikam 7.10.0
> fish: Job 1, 'digikam --version' terminated by signal SIGSEGV (Address boundary error)
> ```

Really? I just tested commit 1e07e5480d8fceac95be7eaaced4885d1859ed85 from your PR #228408 and I don't have any crash or error anymore
