From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitLab segfaults with Puma
Date: Tue, 16 Mar 2021 21:14:38 +0000
Message-ID: <116026.c800610516@nixpkgs.nixlore.dev>
In-Reply-To: <116026@nixpkgs.nixlore.dev>
References: <116026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116026#issuecomment-800610516
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, that's not good. If we can't find a solution reasonably fast, I guess we'll have to revert back to unicorn.

I haven't experienced any crashes with puma using the standard omniauth oidc provider and I can't see anything obvious to blame it on in the trace either. Do you have a more complete gitlab config with the provider packaged that I can try in a vm?
