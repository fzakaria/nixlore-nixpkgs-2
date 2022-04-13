From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chicken: disable tests for darwin
Date: Wed, 13 Apr 2022 23:00:22 +0000
Message-ID: <168548.c1098557544@nixpkgs.nixlore.dev>
In-Reply-To: <168548@nixpkgs.nixlore.dev>
References: <168548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168548#issuecomment-1098557544
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems reasonable enough, but couldn't we also fix it by adding the binaries it's expecting to `checkInputs`?
