From: "dylanmtaylor" <dylanmtaylor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers.scalr: init at 1.0.4
Date: Tue, 21 Mar 2023 16:36:42 +0000
Message-ID: <222376.c1478189300@nixpkgs.nixlore.dev>
In-Reply-To: <222376@nixpkgs.nixlore.dev>
References: <222376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222376#issuecomment-1478189300
X-GitHub-Login: dylanmtaylor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need some help with this on the SHAs. Can you give me a good way to get those?

I tried this:

➜  nixpkgs git:(terraform-providers-scalr) nix-prefetch-url --unpack https://github.com/Scalr/terraform-provider-scalr/archive/refs/tags/v1.0.4.tar.gz | xargs nix hash to-sri --type sha256 --extra-experimental-features nix-command
path is '/nix/store/6s8bhwchjd4pmqday7sc12zd3wcjn890-v1.0.4.tar.gz'
sha256-you7ohHHLbTAzwkEiErPSgf8Ppuw+EoZ+CDfOi35J4w=
