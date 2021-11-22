From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docbook to CommonMark Best Practices
Date: Mon, 22 Nov 2021 21:10:24 +0000
Message-ID: <105243.c975921296@nixpkgs.nixlore.dev>
In-Reply-To: <105243@nixpkgs.nixlore.dev>
References: <105243@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/105243#issuecomment-975921296
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS manpages are generated from the options subset of the manual and if we produced a markdown as the intermediate, we would need markdown to *roff converter. But we would have to convert option descriptions to markdown first, which is one of the most complicated parts given our closure requirements.

When we have done that, it might even make sense to use NixOS options with Markdown → DocBook → *roff, since nothing really beats the closure size of docbook-xsl for manpage generation.
