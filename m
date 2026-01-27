From: "corps-fini" <corps-fini@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] texinfo: add support for epub
Date: Tue, 27 Jan 2026 18:56:54 +0000
Message-ID: <235203.c3806945166@nixpkgs.nixlore.dev>
In-Reply-To: <235203@nixpkgs.nixlore.dev>
References: <235203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235203#issuecomment-3806945166
X-GitHub-Login: corps-fini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be great to have `Archive::Zip` available for `texinfo`. 

> I _suspect_ it will be problematic to add this dependency for the default version of texinfo which is used in very deep dependencies (including `stdenv` on `*-linux`).

Sorry for the notification after almost 3 years... What would be the issue?

Regarding the discussion about `texinfoFull`: there's already `texinfoInteractive`, does it make sense to add the dependency to `texinfoInteractive` and eventually rename it to `texinfoFull`?

Change tentative: https://github.com/NixOS/nixpkgs/pull/485091.
