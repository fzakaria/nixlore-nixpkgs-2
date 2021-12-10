From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/49] Generate tiny compiled binary for wrapping executables
Date: Fri, 10 Dec 2021 06:13:53 +0000
Message-ID: <124556.c990647755@nixpkgs.nixlore.dev>
In-Reply-To: <124556@nixpkgs.nixlore.dev>
References: <124556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124556#issuecomment-990647755
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth did you notice we've had 2 review discussions left open? They are an indicator that `makeWrapper` doesn't work on Darwin because of the sanitizers enabled and even on Linux they are a too big performance price to pay for safety.
