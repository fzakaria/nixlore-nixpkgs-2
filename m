From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: QT6 programs fail when using a custom keyboard layout
Date: Wed, 19 Apr 2023 15:32:26 +0000
Message-ID: <226484.c1514944819@nixpkgs.nixlore.dev>
In-Reply-To: <226484@nixpkgs.nixlore.dev>
References: <226484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226484#issuecomment-1514944819
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@apfelkuchen6 thank you for linking the relevant code, and for the suggestion for a patch here!

I applied something pretty close to what you suggested, and it seems to fix the crash, so I put up a PR over here: https://github.com/NixOS/nixpkgs/pull/227077

If anyone else on this issue wants to try that patch, it'd be welcome... just be warned that building qtwebengine will take a while, so you know, be prepared for that.
