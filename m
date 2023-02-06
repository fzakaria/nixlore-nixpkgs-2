From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/stage-1: build extraUtils without compiler
Date: Mon, 06 Feb 2023 23:03:26 +0000
Message-ID: <213782.c1419906297@nixpkgs.nixlore.dev>
In-Reply-To: <213782@nixpkgs.nixlore.dev>
References: <213782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213782#issuecomment-1419906297
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How did you find it? :)

I debugged why when remote building unnecessary packages got copied to the builders and stumbled upon this.
