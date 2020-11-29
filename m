From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] criu: Switch to Python 3
Date: Sun, 29 Nov 2020 13:55:03 +0000
Message-ID: <105360.c735398615@nixpkgs.nixlore.dev>
In-Reply-To: <105360@nixpkgs.nixlore.dev>
References: <105360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105360#issuecomment-735398615
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can add `wrapPython` to `nativeBuildInputs`, and then in the `postFixup` invoke `wrapPythonPrograms`. The existing wrapping code can be replaced with `makeWrapperArgs = [ "--prefix PATH : ..." ]`.
