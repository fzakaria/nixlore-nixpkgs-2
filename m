From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] openssh: add {Allow,Deny}{Users,Groups} settings
Date: Fri, 21 Apr 2023 22:28:13 +0000
Message-ID: <227442.c1518390966@nixpkgs.nixlore.dev>
In-Reply-To: <227442@nixpkgs.nixlore.dev>
References: <227442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227442#issuecomment-1518390966
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

one of the advantage of `settings` IMO is that you dont have to explicit the options, thus helping with maintainance.
You had to explicit those because of mkValueStringSshd concatenating with `,` ?
I was exploring an alternative in https://github.com/NixOS/nixpkgs/pull/215397 with ` listsAsDuplicateKeys = true;` but I was worried it would result in inconsistent behavior for some options 
https://github.com/NixOS/nixpkgs/pull/215397/files#diff-909cff3303f72af4beab9cc703252041321d4df4d5fe94729505a35165787fa4R25

To answer your last questions, your suggestion is not a breaking change.
