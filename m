From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] directx-shader-compiler: build with gcc11 for i686
Date: Mon, 20 Feb 2023 12:24:07 +0000
Message-ID: <216796.c1436922090@nixpkgs.nixlore.dev>
In-Reply-To: <216796@nixpkgs.nixlore.dev>
References: <216796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216796#issuecomment-1436922090
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~That's a different package than in the referenced issue, but possibly same problem and workaround.~  (I'm sorry)

It's good to check if things work in practice, as mixing compiler versions can cause issues (e.g. with C++ stuff), especially when `/run/opengl-driver/*` gets injected impurely.
