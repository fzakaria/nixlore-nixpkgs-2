From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modemmanager: fix build
Date: Tue, 14 Feb 2023 21:38:00 +0000
Message-ID: <216344.c1430411088@nixpkgs.nixlore.dev>
In-Reply-To: <216344@nixpkgs.nixlore.dev>
References: <216344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216344#issuecomment-1430411088
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The examples are actually installed to `datadir`. With your patch, they will not be installed at all.
