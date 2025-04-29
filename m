From: "matklad" <matklad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciiidoctor-web-pdf: init at 1.0.0-alpha.14
Date: Tue, 29 Apr 2025 18:59:51 +0000
Message-ID: <142727.c2839916999@nixpkgs.nixlore.dev>
In-Reply-To: <142727@nixpkgs.nixlore.dev>
References: <142727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142727#issuecomment-2839916999
X-GitHub-Login: matklad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ZainKergaye FWIW, while I used to be a _huge_ fan of asciidoctor-web-pdf, these days I solve the problem by:

- compiling whatever document I have to HTML
- proving a "PDF" stylesheet using `@media print`
- and manually clicking my browser's print button.

In other words, using browsers layout engine to get a PDF output is still a smart thing to do, but you don't really need complicated tools to do that, DYI is feasible and is actually simpler, at least for me.
