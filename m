From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Linux 5.15
Date: Tue, 02 Nov 2021 19:41:57 +0000
Message-ID: <144079.c958110904@nixpkgs.nixlore.dev>
In-Reply-To: <144079@nixpkgs.nixlore.dev>
References: <144079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144079#issuecomment-958110904
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Princemachiavelli:

 - https://www.phoronix.com/scan.php?page=news_item&px=Linux-5.15-Werror
 - https://www.phoronix.com/scan.php?page=news_item&px=GNU-Linux-Libre-5.15
 
 AFAIK
 
 > Then brought up in this heated conversation by Marco Elver was the idea of just enabling "-Werror" when doing a "COMPILE_TEST" kernel build for wanting to push the warning-as-error reporting to those compile testing the kernels. That path seems to be gaining ground and Linus calling it as "reasonable" change. That COMPILE_TEST approach for -Werror seems to be gaining ground as other upstream developers voice their opinion how they've also had to resort to disabling the new behavior to provide successful kernel builds. 
 
 This became the case and 5.15 has `-Werror` only on `COMPILE_TEST`.
