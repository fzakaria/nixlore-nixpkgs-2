From: "resolritter" <resolritter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libva errors due to missing dependency on google-chrome
Date: Thu, 01 Apr 2021 14:11:57 +0000
Message-ID: <118240.c811936186@nixpkgs.nixlore.dev>
In-Reply-To: <118240@nixpkgs.nixlore.dev>
References: <118240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118240#issuecomment-811936186
X-GitHub-Login: resolritter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, right... I thought this could be solved by adding LLVM to the `.nix` file

If it's an external issue then I'll try to figure out on my own. Thanks.

> Does this only print an error or does Chrome fail to launch?

It only prints an error. It's not strictly necessary for running the program... Although GPU acceleration then gets disabled, which is unfortunate. Oh, well. Thanks for the response.
