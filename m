From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vim plugins can't be updated (github 429)
Date: Wed, 08 Jul 2020 18:31:59 +0000
Message-ID: <91339.c655685092@nixpkgs.nixlore.dev>
In-Reply-To: <91339@nixpkgs.nixlore.dev>
References: <91339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91339#issuecomment-655685092
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had some success using `hub api` and their graphql endpoint for the terraform provider bump script - this should at least allow you to get the latest tag and whether there are any submodules in the same request. (And possibly some batching to look up multiple repositories per query).
