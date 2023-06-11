From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] darwin.system_cmds: fix build with clang 16
Date: Sun, 11 Jun 2023 16:48:46 +0000
Message-ID: <235487.r1473760040@nixpkgs.nixlore.dev>
In-Reply-To: <235487@nixpkgs.nixlore.dev>
References: <235487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235487#pullrequestreview-1473760040
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I was enabling the wrong warning as error, should've been `implicit-function-declaration` >.<

LGTM now!

Reviewed-by: toonn <toonn@users.noreply.github.com>
