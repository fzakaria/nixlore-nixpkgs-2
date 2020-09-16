From: "ryneeverett" <ryneeverett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] [WIP] chromium.withPackages/chromium-extensions: init
Date: Wed, 16 Sep 2020 03:26:58 +0000
Message-ID: <98014.c693147729@nixpkgs.nixlore.dev>
In-Reply-To: <98014@nixpkgs.nixlore.dev>
References: <98014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98014#issuecomment-693147729
X-GitHub-Login: ryneeverett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'd still like to be able to build (for example) chromium.withPackages (ps: [ ps.ublock-origin ]), and then immediately execute it via ./result/bin/chromium.

I don't necessarily agree with your other points but this one I have no answer to. If a package can exist without a profile then the profile is useless for linking dependencies in this way.
