From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: add default listen port options
Date: Sat, 29 Oct 2022 21:21:04 +0000
Message-ID: <198529.c1295979652@nixpkgs.nixlore.dev>
In-Reply-To: <198529@nixpkgs.nixlore.dev>
References: <198529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198529#issuecomment-1295979652
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally I feel like there are too many tiny little options like this that overly complicate the code... but meh 🤷‍♂️

`services.nginx.virtualHosts.<name>.listen` really isn't doing it for you?
