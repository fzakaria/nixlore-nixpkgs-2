From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/make-options-doc: replace xslt with python where possible, remove olinkdb
Date: Mon, 23 Jan 2023 22:48:10 +0000
Message-ID: <212289.c1401112292@nixpkgs.nixlore.dev>
In-Reply-To: <212289@nixpkgs.nixlore.dev>
References: <212289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212289#issuecomment-1401112292
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> At least it lets me generate a table of contents easily, and manipulate the structure of the generated document

the rendering tool this will all become in due course can have many output formats. we could keep docbook export support around for probably quite a long time, but we'd rather not use it as an intermediate for other outputs if at all possible. ideally we'd add converters targeting other formats that have all the necessary features, but aren't quite as far from the in-tree inputs.
