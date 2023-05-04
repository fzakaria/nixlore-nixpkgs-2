From: "nagy" <nagy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnxruntime: 1.13.1 -> 1.15.1 and build on Darwin
Date: Thu, 04 May 2023 08:15:11 +0000
Message-ID: <226734.c1534273380@nixpkgs.nixlore.dev>
In-Reply-To: <226734@nixpkgs.nixlore.dev>
References: <226734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226734#issuecomment-1534273380
X-GitHub-Login: nagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If we decide to use this current approach, the commits would need to be squashed before we want to merge.

I am still thinking about an alternative way. There is a csv-like file at https://github.com/microsoft/onnxruntime/blob/main/cmake/deps.txt where they track the dependencies in a somewhat readable format. If it would be helpful, I could try to come up with an updatescript that generates the expressions that we currently hand-code. With the hope, that this file will be around for a while.
