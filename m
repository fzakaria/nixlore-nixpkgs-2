From: "ThibaultLemaire" <ThibaultLemaire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Update and fix Linphone
Date: Thu, 14 Apr 2022 07:02:47 +0000
Message-ID: <157178.c1098776321@nixpkgs.nixlore.dev>
In-Reply-To: <157178@nixpkgs.nixlore.dev>
References: <157178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157178#issuecomment-1098776321
X-GitHub-Login: ThibaultLemaire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What you linked seems to be a shallow copy of the original library which resides [here](https://sourceforge.net/p/ed448goldilocks/code/ci/master/tree/) I believe, and has seen changes last year.

As to why we're using crypto primitives from decaf if the same are available in OpenSSL, that is a good question... That I shall have to ask my colleagues, as I'm not a security expert, and this work was prior to my enrollment.

Also, let us agree that this is orthogonal to making Linphone run on NixOS, and would have to be fixed (if at all) upstream in an upcoming release of Linphone.
