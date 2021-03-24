From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] traefik: add patch for CVE-2021-27375
Date: Wed, 24 Mar 2021 23:40:21 +0000
Message-ID: <117536.c806252913@nixpkgs.nixlore.dev>
In-Reply-To: <117536@nixpkgs.nixlore.dev>
References: <117536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117536#issuecomment-806252913
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would prefer the bump instead of the backport because traefik is a security related software and you probably always want to run the latest version. Also see https://doc.traefik.io/traefik/migration/v2/#v22-to-v23 which are very minor.
