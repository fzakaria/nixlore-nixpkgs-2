From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't run gradle in Darwin derivations: Failed to load native library 'libnative-platform.dylib' for Mac OS X x86_64.
Date: Tue, 16 Mar 2021 16:23:27 +0000
Message-ID: <116529.c800407675@nixpkgs.nixlore.dev>
In-Reply-To: <116529@nixpkgs.nixlore.dev>
References: <116529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116529#issuecomment-800407675
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting `GRADLE_USER_HOME=".gradle"` makes it work; seems like gradle just tries to access some location it shouldn't.
