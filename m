From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: Qt 6
Date: Fri, 16 Jul 2021 04:17:23 +0000
Message-ID: <108008.c881163775@nixpkgs.nixlore.dev>
In-Reply-To: <108008@nixpkgs.nixlore.dev>
References: <108008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108008#issuecomment-881163775
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was also trying packaging Qt 6, during the process, I found these lines: https://github.com/qt/qtbase/blob/442d367c4084b581fabb9cd2a48ee514a64527f2/cmake/QtBuild.cmake#L19-L38  
Which might hinder it being a multi output derivation.
