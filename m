From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: syncthing fails to delete old folders
Date: Fri, 06 Oct 2023 09:21:05 +0000
Message-ID: <259256.c1750266303@nixpkgs.nixlore.dev>
In-Reply-To: <259256@nixpkgs.nixlore.dev>
References: <259256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259256#issuecomment-1750266303
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * define a folder with id "xxx"
> 
> * define a folder with id "yyyzzzxxx";

Thanks for spotting the issue and reporting :) It sounds to me like a `grep -q` issue not being accurate... Maybe only the 1st commit in https://github.com/NixOS/nixpkgs/pull/259259 does the job?
