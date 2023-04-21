From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/authelia: Allow using Unix sockets
Date: Fri, 21 Apr 2023 10:40:52 +0000
Message-ID: <227346.c1517633560@nixpkgs.nixlore.dev>
In-Reply-To: <227346@nixpkgs.nixlore.dev>
References: <227346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227346#issuecomment-1517633560
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can someone link me authelia Unix socket support in the docs? Im not finding anything

Authelia itself does not support listening on unix domain sockets yet, but it can connect to other services over uds, redis or postgresql, for example.
