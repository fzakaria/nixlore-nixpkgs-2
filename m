From: "pshirshov" <pshirshov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Enable Nvidia GBM patches for Sway
Date: Wed, 20 Oct 2021 18:36:24 +0000
Message-ID: <142234.c947934416@nixpkgs.nixlore.dev>
In-Reply-To: <142234@nixpkgs.nixlore.dev>
References: <142234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142234#issuecomment-947934416
X-GitHub-Login: pshirshov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In fact Nvidia already implemented what they need (though some unrelesed patches for mesa/etc are still required).

Though Sway guys added some code specifically intended to prevent it launching on Nvidia. I guess once everything gets released we'll need to add a small patch into sway formula to let it working.
