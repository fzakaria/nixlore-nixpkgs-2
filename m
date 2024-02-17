From: "abmantis" <abmantis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [AMDGPU/Mesa] Wrong primary adapter with dual GPU setup?
Date: Sat, 17 Feb 2024 23:39:01 +0000
Message-ID: <228586.c1950557069@nixpkgs.nixlore.dev>
In-Reply-To: <228586@nixpkgs.nixlore.dev>
References: <228586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228586#issuecomment-1950557069
X-GitHub-Login: abmantis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This issue is back since mesa on unstable is 23.3.5, while on stable is 23.1.9.
Unfortunately, `inputs.nixpkgs.follows = "nixpkgs"` also does not work, since wlroots does not build with stable nixpkgs.
