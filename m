From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenvBootstrapTools: use cctools-port
Date: Fri, 14 Jul 2023 22:36:20 +0000
Message-ID: <243527.c1636517445@nixpkgs.nixlore.dev>
In-Reply-To: <243527@nixpkgs.nixlore.dev>
References: <243527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243527#issuecomment-1636517445
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I admit I don't know exactly what that bootstrap tools job is testing, but indeed restricting `strip` and `install_name_tool` to running only on files that pass `isMachO` fixes the test locally for me.
