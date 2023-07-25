From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fonts: rename fonts.fonts option to fonts.packages, other cleanups
Date: Tue, 25 Jul 2023 08:57:45 +0000
Message-ID: <244332.c1649413801@nixpkgs.nixlore.dev>
In-Reply-To: <244332@nixpkgs.nixlore.dev>
References: <244332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244332#issuecomment-1649413801
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be good to get an error that explains what the options were renamed to. When rebuilding my config I just got
``error: The option `fonts.enableDefaultFonts' does not exist.``
and had to look at the source code to find the new name
