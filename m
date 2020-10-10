From: "jeremypenner" <jeremypenner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos: After upgrading from 20.03 to 20.09, mysql no longer starts
Date: Sat, 10 Oct 2020 23:58:03 +0000
Message-ID: <100177.c706627605@nixpkgs.nixlore.dev>
In-Reply-To: <100177@nixpkgs.nixlore.dev>
References: <100177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100177#issuecomment-706627605
X-GitHub-Login: jeremypenner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be perfectly honest, this is the first time I have done a NixOS upgrade and I didn't think to look for release notes. I will know better where to look for answers next time. (I actually had a lot of trouble finding the manual at all, since https://nixos.org/manual/nixos/stable/ still points at 20.03 and https://nixos.org/manual/nixos/unstable/ points at 21.03. I'm not 100% certain why I assumed 20.09 was fully released - possibly just because it showed up in https://search.nixos.org/ ? Looking stuff up from that site is how I do the vast majority of my work with NixOS.)

If I'd come across that message I think it would have been clear to me that I should roll back my system and perform that step. The rest of the upgrade experience was very helpful, with multiple warnings pointing out deprecated options and updated ways of doing things, so perhaps that lulled me into a false sense of security that there'd be some warning about this as well. (Of course now that I understand what the problem is, I understand that it's not really possible to validate it as part of the nix build process.)
