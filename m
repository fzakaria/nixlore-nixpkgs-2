From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmake: fix CMAKE_FIND_FRAMEWORK
Date: Tue, 28 Jul 2020 21:43:09 +0000
Message-ID: <94090.r457050143@nixpkgs.nixlore.dev>
In-Reply-To: <94090@nixpkgs.nixlore.dev>
References: <94090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94090#pullrequestreview-457050143
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Not a mac OS user, but the changes make sense.

I am a bit puzzled that darwin-specific flags should trigger a mass rebuild on linux like this.

Maybe merge in staging instead of master ?

Reviewed-by: layus <layus@users.noreply.github.com>
