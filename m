From: "lovek323" <lovek323@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] awscli: 1.18.150 -> 1.18.185
Date: Wed, 25 Nov 2020 01:14:22 +0000
Message-ID: <104816.c733399981@nixpkgs.nixlore.dev>
In-Reply-To: <104816@nixpkgs.nixlore.dev>
References: <104816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104816#issuecomment-733399981
X-GitHub-Login: lovek323
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is it possible to overwrite the version and hash of the original coloroma package or use an newer version without causing issues?

It seems that a quite a few other packages depend on it, and I'm moving _backwards_ by a patch number, so I thought it was probably wise to do it only for this specific package. Using a newer version won't fit the requirements for the `awscli` tool.
