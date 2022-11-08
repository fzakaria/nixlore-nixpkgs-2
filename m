From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.dill: 0.3.5.1 -> 0.3.6
Date: Tue, 08 Nov 2022 11:55:21 +0000
Message-ID: <198883.c1307089550@nixpkgs.nixlore.dev>
In-Reply-To: <198883@nixpkgs.nixlore.dev>
References: <198883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198883#issuecomment-1307089550
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because it breaks splicing. It is really common to use this outside of pythonPackages where it saves code but there we also do not need splicing.
