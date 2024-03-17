From: "mcwitt" <mcwitt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.nsight_systems: `nsys-ui` binary fails to start
Date: Sun, 17 Mar 2024 22:19:58 +0000
Message-ID: <232458.c2002636716@nixpkgs.nixlore.dev>
In-Reply-To: <232458@nixpkgs.nixlore.dev>
References: <232458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232458#issuecomment-2002636716
X-GitHub-Login: mcwitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SomeoneSerge 

> Has wrapQtAppsHook got anything to do with this?

Oh hmm, I hadn't even noticed the xmessage error. In any case, this seems to be a red herring, as https://github.com/graham33/nixpkgs/commit/1ed0f5c959947d2d707d991a4804438ef73eb204 seems to fix the issue for me.
