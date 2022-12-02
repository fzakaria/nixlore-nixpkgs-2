From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `openjdk17` FTBFS on WSL2 specifically
Date: Fri, 02 Dec 2022 19:52:56 +0000
Message-ID: <204152.c1335764290@nixpkgs.nixlore.dev>
In-Reply-To: <204152@nixpkgs.nixlore.dev>
References: <204152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204152#issuecomment-1335764290
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We need to patch that. Neither do we want to provide cygpath nor can we wslpath because that would most likely try to escape the sandbox.
