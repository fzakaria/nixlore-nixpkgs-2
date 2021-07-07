From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape/textext: init at 1.8.1
Date: Wed, 07 Jul 2021 00:21:52 +0000
Message-ID: <121711.c875170455@nixpkgs.nixlore.dev>
In-Reply-To: <121711@nixpkgs.nixlore.dev>
References: <121711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121711#issuecomment-875170455
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I peeked at the code a bit and we would need to use basename on the path here when it is the default one:

https://github.com/textext/textext/blob/2f1e11c6671756d4693ad497d9f5b28d0e51e214/textext/base.py#L367

We probably would not even need to re-add it, thanks to:

https://github.com/textext/textext/blob/2f1e11c6671756d4693ad497d9f5b28d0e51e214/textext/base.py#L235-L236

But we can merge this as is and return to this later if you do not feel like addressing that now.
