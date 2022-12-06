From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/manual: document kernel backporting policy and implications of it
Date: Tue, 06 Dec 2022 19:36:10 +0000
Message-ID: <204780.c1339908912@nixpkgs.nixlore.dev>
In-Reply-To: <204780@nixpkgs.nixlore.dev>
References: <204780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204780#issuecomment-1339908912
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (yes I know that linking the rendered manual from the doc is ugly, but apparently we cannot link `#sec-`-sections from the option's doc, cc @pennae for that)

the way you did it is the only way we currently have. you could also link to just `index.html#sec-networking` and have it work in local builds as well, though that might break the options search again :slightly_frowning_face: (though that could add special handling for relative targets, which we could at some point also add to the main docs build as a consistency check -- @ncfavier?)
