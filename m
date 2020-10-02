From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CMake gets rebuilt for cross because of run-time dependency on pkg-config
Date: Fri, 02 Oct 2020 14:28:09 +0000
Message-ID: <99325.c702766043@nixpkgs.nixlore.dev>
In-Reply-To: <99325@nixpkgs.nixlore.dev>
References: <99325@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99325#issuecomment-702766043
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What's the issue exactly?

CMake is rebuilt when it's target platform changes..

> If you mean moving pkgconfig to nativeBuildInputs then that sounds fine to me.

Oh, I assume it had some `nativeBuildInputs` and so it was in `buildInputs` in purpose, but maybe it wasn't!

~~Also, do we know what the setup hook is a `buildInput`?~~

Oh yeah, because CMake kinda bootstraps itself.
