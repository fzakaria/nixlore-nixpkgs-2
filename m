From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.pkgs.scipy ignores when tests failed
Date: Tue, 01 Aug 2023 11:29:38 +0000
Message-ID: <246453.c1660126742@nixpkgs.nixlore.dev>
In-Reply-To: <246453@nixpkgs.nixlore.dev>
References: <246453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246453#issuecomment-1660126742
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the report. I have a vague memory that we handled that with `sys.exit` in #239969 but I guess not. A fix is upcoming (tested as of currently).

Do you want to also fix that failing test before `staging-next` is merged to `master`? Should be rather simple to only disable it.
