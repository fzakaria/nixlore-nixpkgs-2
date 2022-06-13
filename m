From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] various cross and gobject-introspection fixes
Date: Mon, 13 Jun 2022 18:51:56 +0000
Message-ID: <177538.c1154264286@nixpkgs.nixlore.dev>
In-Reply-To: <177538@nixpkgs.nixlore.dev>
References: <177538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177538#issuecomment-1154264286
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we now start setting strictDeps on these too or do you want to defer that?

lets do it in a separate pr

i use a command like this to generate the list of attrs and then i input that in to diffing
`git diff --name-only HEAD HEAD~6 | rev | cut -d '/' -f 2 | rev > attrlist`
