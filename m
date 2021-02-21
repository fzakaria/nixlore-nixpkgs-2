From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-limit: 0.0.5 -> 0.0.6, shellhub-agent: 0.5.1 -> 0.5.2
Date: Sun, 21 Feb 2021 00:31:58 +0000
Message-ID: <113847.c782771485@nixpkgs.nixlore.dev>
In-Reply-To: <113847@nixpkgs.nixlore.dev>
References: <113847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113847#issuecomment-782771485
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I looked at the proposed suggestion to avoid using `buildFlagsArray` however, I did not find an alternative. Looking at similar packages, which also use Go `ldflags` build options, they do the same.
