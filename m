From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa-demos is packaged "twice"
Date: Thu, 01 Sep 2022 19:20:47 +0000
Message-ID: <89109.c1234687262@nixpkgs.nixlore.dev>
In-Reply-To: <89109@nixpkgs.nixlore.dev>
References: <89109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89109#issuecomment-1234687262
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it'd be a good idea to make glxinfo and glxgears separate outputs of mesa-demos instead and expose them as top-level attrs via aliases.

That way you still get to choose to only install the minimal set most people would use to verify OGL support.
