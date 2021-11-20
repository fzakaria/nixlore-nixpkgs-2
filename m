From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fprintd-tod: fix the build
Date: Sat, 20 Nov 2021 10:26:33 +0000
Message-ID: <146737.c974628583@nixpkgs.nixlore.dev>
In-Reply-To: <146737@nixpkgs.nixlore.dev>
References: <146737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146737#issuecomment-974628583
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to clarify: `fprintd-tod` is essentially another instance of `fprintd` but with replaced dependency. So what I wanted to do is to override `src` attribute.

I'm not sure if I understood the request correctly. Do I have to move the override into a separate file? (I see similar overrides in the same file btw, didn't know it's not allowed)
