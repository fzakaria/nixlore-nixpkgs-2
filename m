From: "dwoffinden" <dwoffinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dns-over-https: init at 2.2.2
Date: Sun, 22 Nov 2020 11:12:33 +0000
Message-ID: <104530.c731731410@nixpkgs.nixlore.dev>
In-Reply-To: <104530@nixpkgs.nixlore.dev>
References: <104530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104530#issuecomment-731731410
X-GitHub-Login: dwoffinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be great if you could add some integration with the unbound module or at least mention it in the example values.

Added it as an example to that option. IMO there's nothing special about a local unbound, it could equally well delegate to a local bind, or another kind of proxy. I could add an option to use the local one, or delegate to resolvconf, but I think the one-line example is easiest and most flexible for now?
