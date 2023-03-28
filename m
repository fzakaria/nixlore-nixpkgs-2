From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anki: 2.1.15 -> 2.1.60
Date: Tue, 28 Mar 2023 11:11:47 +0000
Message-ID: <221229.c1486665477@nixpkgs.nixlore.dev>
In-Reply-To: <221229@nixpkgs.nixlore.dev>
References: <221229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221229#issuecomment-1486665477
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I moved qtwayland to be linux only. That one makes sense.

Unfortunately, I'm pretty sure PyQt6_WebEngine is required for anki to function at all, so I don't think we can make that one linux only.

I think that means getting anki working on darwin depends on https://github.com/NixOS/nixpkgs/issues/183383.

Should we mark it as broken for darwin, or leave it as is, or is there something else we might be able to do?
