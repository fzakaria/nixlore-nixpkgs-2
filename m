From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: better check that withPerl=false prevents perl reference
Date: Wed, 26 Jan 2022 22:07:27 +0000
Message-ID: <156776.c1022647512@nixpkgs.nixlore.dev>
In-Reply-To: <156776@nixpkgs.nixlore.dev>
References: <156776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156776#issuecomment-1022647512
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why not keep the `disallowedReferences` to keep this from regressing again? Looking at #19965 it seems like it has in the past.
