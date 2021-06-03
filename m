From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] samba4: mark enableGlusterFS as broken
Date: Thu, 03 Jun 2021 04:16:08 +0000
Message-ID: <112358.c853548208@nixpkgs.nixlore.dev>
In-Reply-To: <112358@nixpkgs.nixlore.dev>
References: <112358@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112358#issuecomment-853548208
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This change broke sambaFull, because it sets `enableGlusterFS = true;`.

IIRC sambaFull was already broken, because enableGlusterGS was broken. This just marked it as broken.

Did the feature compile in your experience?
