From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] element-{web,desktop}: compile from source
Date: Fri, 20 May 2022 07:03:47 +0000
Message-ID: <172928.c1132546567@nixpkgs.nixlore.dev>
In-Reply-To: <172928@nixpkgs.nixlore.dev>
References: <172928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172928#issuecomment-1132546567
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Without a backport, it's going to be hell to maintain, and users on stable versions of NixOS will probably just never get updates to Element.

If we just backport everything because that's easier to maintain, we might as well not have a stable distro. Backports are for important and wherever possible compatible bug fixes, even if it's a bit more effort to do.
