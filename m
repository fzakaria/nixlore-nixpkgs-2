From: "ole-tange" <ole-tange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] parallel: add disableNagMessage
Date: Wed, 27 Jan 2021 17:20:24 +0000
Message-ID: <110633.c768442067@nixpkgs.nixlore.dev>
In-Reply-To: <110633@nixpkgs.nixlore.dev>
References: <110633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110633#issuecomment-768442067
X-GitHub-Login: ole-tange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems there is some confusion as to:

* whether the citation notice breaks scripts (It does not. People wrongly claim so but not a single time has that been shown to happen. https://git.savannah.gnu.org/cgit/parallel.git/tree/doc/citation-notice-faq.txt#n38)
* whether the notice is GPL3 compliant (It is according to RMS https://git.savannah.gnu.org/cgit/parallel.git/tree/doc/citation-notice-faq.txt#n27)
* whether you can patch out the notice and thus fork the program (You can, but then you cannot call the program GNU Parallel nor can you use "GNU Parallel" in the description or documentation: https://git.savannah.gnu.org/cgit/parallel.git/tree/doc/citation-notice-faq.txt#n110).
* whether it is preferable to not be distributed at all (or distributed as non-free) over not having the notice (It is preferable not to be distributed at all or as non-free https://git.savannah.gnu.org/cgit/parallel.git/tree/doc/citation-notice-faq.txt#n133)

Please read: https://git.savannah.gnu.org/cgit/parallel.git/tree/doc/citation-notice-faq.txt

Especially the last section is relevant.
