From: "athyfr" <athyfr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: ERPnext
Date: Thu, 13 Mar 2025 17:38:44 +0000
Message-ID: <241921.c2722149920@nixpkgs.nixlore.dev>
In-Reply-To: <241921@nixpkgs.nixlore.dev>
References: <241921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241921#issuecomment-2722149920
X-GitHub-Login: athyfr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do we need frappe-bench before this?
> 
> This PR may be abandoned [#214800](https://github.com/NixOS/nixpkgs/pull/214800), in case we need https://github.com/frappe/bench as a dependency.

I'm not too experienced (just starting), but I think frappe-bench could be used for the packaging (as a 'build dependency').

ERPNext uses frappe-bench for installation in the existing official installation methods.

Of course, it's also possible Nix could take its place.

*I'm relatively new to NixOS and development in general, so take my response with a grain of salt.*
