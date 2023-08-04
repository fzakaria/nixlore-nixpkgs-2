From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] all-packages: Fix indentation
Date: Fri, 04 Aug 2023 01:14:56 +0000
Message-ID: <247047.c1664836524@nixpkgs.nixlore.dev>
In-Reply-To: <247047@nixpkgs.nixlore.dev>
References: <247047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247047#issuecomment-1664836524
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > The "Checking EditorConfig" test complained about this file.
> 
> We [disable indent size](https://github.com/NixOS/nixpkgs/blob/master/.github/workflows/editorconfig.yml#L38), where did you see it complaining?

Damn. You're right, I was reading the build output wrong:

![image](https://github.com/NixOS/nixpkgs/assets/168301/0c756681-cecb-433e-a2f7-a3626b903b86)

Skipped steps show up and are even highlighted with a different icon (and no hover text). Sorry for the noise.
