From: "dibusure" <dibusure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Discord (ordinary) with openasar doesn't work
Date: Fri, 06 Jan 2023 13:09:26 +0000
Message-ID: <208749.c1373599958@nixpkgs.nixlore.dev>
In-Reply-To: <208749@nixpkgs.nixlore.dev>
References: <208749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208749#issuecomment-1373599958
X-GitHub-Login: dibusure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Run ordinary Discord once (without OpenAsar) so it downloads its main files, then it should run fine with OpenAsar

It helps thanks
I commented strings in `nixpkgs.overlays` rebuilded, launched discord, then uncommented strings in `nixpkgs.overlays`, rebuilded and it works
:smile:
