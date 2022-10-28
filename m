From: "rapenne-s" <rapenne-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] find-tarballs.nix: Include patches
Date: Fri, 28 Oct 2022 21:34:13 +0000
Message-ID: <188626.c1295488057@nixpkgs.nixlore.dev>
In-Reply-To: <188626@nixpkgs.nixlore.dev>
References: <188626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188626#issuecomment-1295488057
X-GitHub-Login: rapenne-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is not applying postFetch a problem?

if you don't apply postFetch, the downloaded file will have a different hash than expected and won't be usable
