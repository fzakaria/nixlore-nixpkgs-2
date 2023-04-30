From: "bendlas" <bendlas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Pgadmin: 6.21 -> 7.0
Date: Sun, 30 Apr 2023 14:07:55 +0000
Message-ID: <226675.c1529033940@nixpkgs.nixlore.dev>
In-Reply-To: <226675@nixpkgs.nixlore.dev>
References: <226675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226675#issuecomment-1529033940
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've got issues after this update:

The web interface tries to access `/static/js/generated/*` files, which lead to 404 errors. I believe ther is a `yarn run bundle` step missing.
