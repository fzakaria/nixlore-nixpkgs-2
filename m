From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Why aren't certificates from security.pki used in the cacert package or some fetchers?
Date: Tue, 20 Oct 2020 13:35:54 +0000
Message-ID: <101119.c712854867@nixpkgs.nixlore.dev>
In-Reply-To: <101119@nixpkgs.nixlore.dev>
References: <101119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101119#issuecomment-712854867
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's a known problem: many libraries and applications use their own set of CAs instead of relying on the system trust store. This is main tracking issue: https://github.com/NixOS/nixpkgs/issues/8247.
