From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] criterion: 2.3.3 -> 2.4.1, used prebuilt packge
Date: Sat, 16 Jul 2022 21:48:28 +0000
Message-ID: <181765.r1041029894@nixpkgs.nixlore.dev>
In-Reply-To: <181765@nixpkgs.nixlore.dev>
References: <181765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181765#pullrequestreview-1041029894
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

> was suffering of bad includes

What does it mean and why not fix that instead?

Also, this breaks non-Linux systems which were supported before. (but doesn't change the supported list)

Other packages which have subtle dependency issues have a package-bin version alternative instead of changing the main one. (see wkhtmltopdf-bin)
