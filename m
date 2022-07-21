From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ix: resholve so we do not have to wrap
Date: Thu, 21 Jul 2022 02:01:59 +0000
Message-ID: <181900.c1190951867@nixpkgs.nixlore.dev>
In-Reply-To: <181900@nixpkgs.nixlore.dev>
References: <181900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181900#issuecomment-1190951867
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ix might be the most simple script we are in fact packaging in nixpkgs, so the overhead issue doesn’t really apply here. I must admit I have become a bit of a resholve fanboy because it’s elegant and provides strong guarantees that we have in fact declared all our inputs correctly.

Should we start doing this across the board? Well, an argument could definitely be made for that, but I think it’s important to get a few of the scripts converted over to actually prove that it works and *then* we can have the conversation about what happens next.
