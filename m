From: "totoroot" <totoroot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: pdfpc
Date: Wed, 03 May 2023 12:18:56 +0000
Message-ID: <229616.c1532926580@nixpkgs.nixlore.dev>
In-Reply-To: <229616@nixpkgs.nixlore.dev>
References: <229616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229616#issuecomment-1532926580
X-GitHub-Login: totoroot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lucc it seems like the issue already got fixed upstream in https://github.com/pdfpc/pdfpc/issues/686 but there is no new release yet.

We either have to target commit d38edfac63bec54173b4b31eae5c7fb46cd8f714 which contains the fix, or wait for the new release.
