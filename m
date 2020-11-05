From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mailman module in NixOS requires postfix even though Mailman supports other MTAs
Date: Thu, 05 Nov 2020 10:09:11 +0000
Message-ID: <102641.c722278115@nixpkgs.nixlore.dev>
In-Reply-To: <102641@nixpkgs.nixlore.dev>
References: <102641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102641#issuecomment-722278115
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see how I could make it work, but the first version of it will require manual editing of Exim's config files (because RFC42-ising Exim will be a pain, even though I have some drafts on how to translate Nix into the syntax that's required), and I'm not sure if it will be merge-worthy enough :3
