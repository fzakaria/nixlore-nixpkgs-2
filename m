From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] httrack: depend on libiconv unconditionally
Date: Sun, 22 Jan 2023 23:40:36 +0000
Message-ID: <212180.c1399642776@nixpkgs.nixlore.dev>
In-Reply-To: <212180@nixpkgs.nixlore.dev>
References: <212180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212180#issuecomment-1399642776
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Would it be beneficial to semi-automatically fix the other ~200 instances of this?

It doesn't seem to be necessary in all cases, and for some packages it would be unnecessary churn, e.g. if they only support Darwin, or only Darwin and Linux.  So until now I've preferred to keep it to ones that I can test.
