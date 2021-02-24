From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishnet: 2.2.4 -> 2.2.5
Date: Wed, 24 Feb 2021 12:09:30 +0000
Message-ID: <113930.c785031976@nixpkgs.nixlore.dev>
In-Reply-To: <113930@nixpkgs.nixlore.dev>
References: <113930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113930#issuecomment-785031976
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shall I set the main package linux only too or is it okay as long as one of the dependencies is linux only?

Upstream mentions darwin support please mark it broken on darwin. If upstream never mentions darwin support please set platforms to Linux only.
