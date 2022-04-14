From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.jaxlib` build failure on x86_64-linux as of `e10c716e`
Date: Thu, 14 Apr 2022 07:43:04 +0000
Message-ID: <168570.c1098806366@nixpkgs.nixlore.dev>
In-Reply-To: <168570@nixpkgs.nixlore.dev>
References: <168570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168570#issuecomment-1098806366
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like a million `remount ro` messages... I'm not seeing any clear failure. Does anyone know what all these `remount ro` messages mean?
