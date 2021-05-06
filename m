From: "futile" <futile@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-language-server: 2020-06-19 -> 2020-10-08
Date: Thu, 06 May 2021 15:28:37 +0000
Message-ID: <121522.c833614891@nixpkgs.nixlore.dev>
In-Reply-To: <121522@nixpkgs.nixlore.dev>
References: <121522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121522#issuecomment-833614891
X-GitHub-Login: futile
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Do you know when `libicu` is required at runtime? I.e., maybe some of the manual deps were only required once `libicu` is in use, but since `libicu` is a shared library it should not depend on dotnet-dependencies _I'd think_. 

I haven't done much python the last days, but I can confirm that all the basic functions, e.g., completion, jump-to-symbol, find-definition, find-references, hover over symbol shows info, docs open when writing a function call, automatic error highlighting work inside a (non-trivial) python project.

Yep, this is on linux (NixOS). I'll ask in the discourse if there's someone with a mac using this `python-language-server` who wants to test.
