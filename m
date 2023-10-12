From: "melvyn2" <melvyn2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hardened profile may be setting unsuitable kernel parameters?
Date: Thu, 12 Oct 2023 23:07:22 +0000
Message-ID: <90704.c1760494168@nixpkgs.nixlore.dev>
In-Reply-To: <90704@nixpkgs.nixlore.dev>
References: <90704@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90704#issuecomment-1760494168
X-GitHub-Login: melvyn2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `page_poison=1`, my hardened VM (x86_64 kvm) shuts down fully during kernel init (I don't have any logs). Removing that parameter allows it to work normally again. Running latest unstable with hardened profile and linux-hardened.
