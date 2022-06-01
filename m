From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] netdata: do not persist ./configure flags to decrease closure size
Date: Wed, 01 Jun 2022 15:10:31 +0000
Message-ID: <175719.c1143735072@nixpkgs.nixlore.dev>
In-Reply-To: <175719@nixpkgs.nixlore.dev>
References: <175719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175719#issuecomment-1143735072
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe disallowedReferences could be added here too to prevent future issues?

Sounds reasonable. Proposed `zlib.dev` as an example reference to guard against: https://github.com/NixOS/nixpkgs/pull/175758
