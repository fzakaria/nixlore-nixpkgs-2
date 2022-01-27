From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: better check that withPerl=false prevents perl reference
Date: Thu, 27 Jan 2022 04:57:33 +0000
Message-ID: <156776.c1022848637@nixpkgs.nixlore.dev>
In-Reply-To: <156776@nixpkgs.nixlore.dev>
References: <156776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156776#issuecomment-1022848637
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I only found a single passing reference to `strictDeps` in the nixpkgs manual which I don't fully understand, but happy to switch to it if you prefer. For now I just updated the `disallowedReferences`.
