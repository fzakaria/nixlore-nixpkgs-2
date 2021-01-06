From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dsniff: unbreak the build
Date: Wed, 06 Jan 2021 21:06:48 +0000
Message-ID: <108591.c755696738@nixpkgs.nixlore.dev>
In-Reply-To: <108591@nixpkgs.nixlore.dev>
References: <108591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108591#issuecomment-755696738
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the suggestion, @symphorien. That also works. As far as I can see, dsniff would then one of only two packages which use gcc9Stdenv (the other being libdnf). Please, you or someone else make the call, I'm not experienced enough to have a well-supported opinion on which approach to use. :-)
