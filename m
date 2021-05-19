From: "attila-lendvai" <attila-lendvai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bee: make it able to start n instances
Date: Wed, 19 May 2021 17:42:26 +0000
Message-ID: <113940.c844325926@nixpkgs.nixlore.dev>
In-Reply-To: <113940@nixpkgs.nixlore.dev>
References: <113940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113940#issuecomment-844325926
X-GitHub-Login: attila-lendvai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FTR, i've converted this back into a draft because meanwhile a new bee release became imminent, and i'll also address this by using umask to avoid leaking secrets: https://github.com/NixOS/nixpkgs/issues/121293
