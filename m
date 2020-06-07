From: "GuillaumeDesforges" <GuillaumeDesforges@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build Pytorch
Date: Sun, 07 Jun 2020 16:38:26 +0000
Message-ID: <89403.c640245559@nixpkgs.nixlore.dev>
In-Reply-To: <89403@nixpkgs.nixlore.dev>
References: <89403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89403#issuecomment-640245559
X-GitHub-Login: GuillaumeDesforges
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok I have seen this: https://github.com/pytorch/pytorch/issues/32638

Corrected by https://github.com/pytorch/pytorch/commit/58cffbff91844217b9f4546e50ea0ab95544cb6a

Which is part of milestone 1.4.1 : https://github.com/pytorch/pytorch/milestone/14
but 1.5.0 seems on the way and the issue still not closed.

Anyway, I will investigate upstream and PR update accordingly
