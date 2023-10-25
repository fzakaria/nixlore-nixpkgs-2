From: "mdarocha" <mdarocha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nuget: 6.3.1.1 -> 6.6.1.2, move out of dotnetPackages
Date: Wed, 25 Oct 2023 16:44:51 +0000
Message-ID: <255386.c1779669574@nixpkgs.nixlore.dev>
In-Reply-To: <255386@nixpkgs.nixlore.dev>
References: <255386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255386#issuecomment-1779669574
X-GitHub-Login: mdarocha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't this PR break `aarch64-linux` compatibility? If so should it?

Hmm, seems like previously the package didn't specify the supported platforms, so I added just x86 to be safe. Since mono seems to be marked as supported, nuget should as well. I'll check it and update it in a new PR
