From: "happyalu" <happyalu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pkg-config: prepend added flags
Date: Tue, 24 Jan 2023 05:57:52 +0000
Message-ID: <207294.c1401430942@nixpkgs.nixlore.dev>
In-Reply-To: <207294@nixpkgs.nixlore.dev>
References: <207294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207294#issuecomment-1401430942
X-GitHub-Login: happyalu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am not sure of the criteria around backporting. At work I'm using an overlay on top of stable with this change to enable go builds with CGO_ENABLED to work correctly with pkg-config. It would be nice to have it in stable if possible, but it does feel like it would cause many things to be rebuilt :)
