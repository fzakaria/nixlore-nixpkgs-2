From: "pborzenkov" <pborzenkov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre-web: init at 0.6.11
Date: Tue, 23 Feb 2021 11:25:17 +0000
Message-ID: <113994.c784132399@nixpkgs.nixlore.dev>
In-Reply-To: <113994@nixpkgs.nixlore.dev>
References: <113994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113994#issuecomment-784132399
X-GitHub-Login: pborzenkov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000  I've addressed your review comments. I've also dropped a command line option and use and env var instead, so there won't be a collision in case upstream introduces `-m` cli option.

I've also added a NixOS module to the PR.
