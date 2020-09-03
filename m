From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dune_2: 2.7.0 -> 2.7.1
Date: Thu, 03 Sep 2020 14:09:37 +0000
Message-ID: <96995.c686518375@nixpkgs.nixlore.dev>
In-Reply-To: <96995@nixpkgs.nixlore.dev>
References: <96995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96995#issuecomment-686518375
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updating `result` breaks `irmin_1`:

> File "src/irmin/type.ml", line 1123, characters 21-24:
1123 |   let rec t: type a. a t -> a decode = function
                            ^^^
Error: The type constructor t expects 2 argument(s),
       but is here applied to 1 argument(s)
