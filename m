From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pure-maps: fix wrapper to include python dependencies
Date: Sat, 13 Mar 2021 15:54:14 +0000
Message-ID: <116209.c798544869@nixpkgs.nixlore.dev>
In-Reply-To: <116209@nixpkgs.nixlore.dev>
References: <116209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116209#issuecomment-798544869
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Happy to change it to `python3.pkgs`. Are there any particular benefits to doing it that way (I guess it prevents a caller accidentally passing in different versions of python for the python3 and python3Packages arguments?). I assume `python3Packages` is better if you don't actually need `python3` itself in the inputs?
