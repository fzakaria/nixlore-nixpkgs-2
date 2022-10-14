From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docbook_sgml_dtd_{3,4}1: factor out into a common subexpression
Date: Fri, 14 Oct 2022 03:47:17 +0000
Message-ID: <195898.c1278442501@nixpkgs.nixlore.dev>
In-Reply-To: <195898@nixpkgs.nixlore.dev>
References: <195898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195898#issuecomment-1278442501
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, it looks like `docbook_sgml_dtd_31` is not used by anything and `docbook_sgml_dtd_41` is only used by `Po4a` so perhaps we could just drop these.
