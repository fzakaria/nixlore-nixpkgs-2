From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling ruby pulls in host package despite it being in nativeBuildInputs
Date: Mon, 22 Jun 2020 07:43:17 +0000
Message-ID: <91265.c647345498@nixpkgs.nixlore.dev>
In-Reply-To: <91265@nixpkgs.nixlore.dev>
References: <91265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91265#issuecomment-647345498
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @FRidh! Is there a short reason why the usual `nativeBuildInputs` machinery didn't do this already? It seems to work when one has `bison=bison`
