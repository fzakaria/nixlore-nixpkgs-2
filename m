From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5: Add the ability to optionally use NSS 3.44
Date: Wed, 29 Jul 2020 08:25:12 +0000
Message-ID: <94101.r457301562@nixpkgs.nixlore.dev>
In-Reply-To: <94101@nixpkgs.nixlore.dev>
References: <94101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94101#pullrequestreview-457301562
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I was able to use this to make qutebrowser work again :+1: 
I have only one question about the code: Did it previously run with nss 3.52 or with nss 3.44? I don't think we should downgrade further than needed to make it work.
And the commit message can be improved as already discussed above. I would suggest "qt5.qwebengine: use nss_3_44".

Reviewed-by: ghost <ghost@users.noreply.github.com>
