From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] DocBook -> CommonMark
Date: Wed, 16 Dec 2020 11:49:08 +0000
Message-ID: <106845.rc544235091@nixpkgs.nixlore.dev>
In-Reply-To: <106845.rc543650832@nixpkgs.nixlore.dev>
References: <106845@nixpkgs.nixlore.dev> <106845.rc543650832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106845#discussion_r544235091
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/builders/trivial-builders.section.md b/doc/builders/trivial-builders.section.md
> @@ -0,0 +1,53 @@
> +# Trivial builders {#sec-trivial-builders}

That recommendation is incorrect. It is a result of using a template for creating issues.

In the original XML file, you can clearly see that `chapter` is the root element. Changing it to `section` will not work since the document is included in place where `chapter`s are expected (DocBook requires strict [`book`](https://tdg.docbook.org/tdg/5.2/book.html) [→ [`part`](https://tdg.docbook.org/tdg/5.2/part.html)] → [`chapter`](https://tdg.docbook.org/tdg/5.2/chapter.html) [→ [`section`](https://tdg.docbook.org/tdg/5.2/section.html)] hierarchy).
