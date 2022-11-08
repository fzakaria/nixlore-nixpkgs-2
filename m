From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arangod: tidy maintainers, preConfigure
Date: Tue, 08 Nov 2022 15:05:52 +0000
Message-ID: <200210.c1307362727@nixpkgs.nixlore.dev>
In-Reply-To: <200210@nixpkgs.nixlore.dev>
References: <200210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200210#issuecomment-1307362727
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When doing this, you might well order `preConfigure` after `postPatch`, as that's the order they get executed.
