From: "fehrenbach" <fehrenbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] frink: init at 2023-01-05
Date: Mon, 30 Jan 2023 16:39:09 +0000
Message-ID: <212801.c1408956601@nixpkgs.nixlore.dev>
In-Reply-To: <212801@nixpkgs.nixlore.dev>
References: <212801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212801#issuecomment-1408956601
X-GitHub-Login: fehrenbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How the author announces new releases?

Updates to this page https://frinklang.org/whatsnew.html (and twitter).

> If the author merely overwrites the file, [...]

Yep, that's my understanding.

> [...] you can use the Web Archive trick

That's a neat trick, thanks for showing me!

I've (just) sent an email to the author to ask about versioned download links. I'll wait some time for an answer before resorting to (admittedly kinda cool) hacks like archive.org.

---

I take it `pname` + `version` is now preferred over `name`? I'll fix that when I get a moment. I wanted to add a test that checks against the version reported by Frink itself anyway.
