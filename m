From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/networking: Add a read-only option for the FQDN
Date: Sun, 11 Oct 2020 05:06:54 +0000
Message-ID: <100155.c706650840@nixpkgs.nixlore.dev>
In-Reply-To: <100155@nixpkgs.nixlore.dev>
References: <100155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100155#issuecomment-706650840
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

again, this is largely my take on nullability or subtle coercing. I think it's less surprising to get an assertion error plainly saying what assumptions are incorrect, instead of getting some coerce-tion error at runtime that's 1 to n steps removed from the actual issue.

EDIT: to @primeos 's credit, he did make the naming explicit that it's null. But often times the way that these errors arise in production are much less desirable. In which some chain of assumptions were made.
