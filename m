From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross compiling ruby pulls in host package despite it being in nativeBuildInputs
Date: Mon, 22 Jun 2020 07:33:16 +0000
Message-ID: <91265.c647340864@nixpkgs.nixlore.dev>
In-Reply-To: <91265@nixpkgs.nixlore.dev>
References: <91265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91265#issuecomment-647340864
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This certainly doesn't seem like a problem specific to ruby btw.

Many expressions have not been written with cross-compilation in mind, and so don't separate native build inputs from host inputs.
