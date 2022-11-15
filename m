From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.gitlab: 3.18.0 -> 3.19.0
Date: Tue, 15 Nov 2022 09:57:38 +0000
Message-ID: <200642.c1315066855@nixpkgs.nixlore.dev>
In-Reply-To: <200642@nixpkgs.nixlore.dev>
References: <200642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200642#issuecomment-1315066855
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've added support for fetchfromgitlab, don't know if it'll be useful other providers or even work with with them but I guess it'll do for now. Bit fragile as we need to override the owner as the registry still points to the github repo.
