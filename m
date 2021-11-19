From: "DeltaEvo" <DeltaEvo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CoreDNS: Allow to build with custom plugins
Date: Fri, 19 Nov 2021 10:36:53 +0000
Message-ID: <146603.c973954965@nixpkgs.nixlore.dev>
In-Reply-To: <146603@nixpkgs.nixlore.dev>
References: <146603@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146603#issuecomment-973954965
X-GitHub-Login: DeltaEvo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think we should provide a way to build coredns with extra plugins. The part that looks tricky to me, is how to combine the source code for those extra plugins with buildGoModule

Yes it would be great. Some parts is already here to do that: the service have a `package` attribute that let you specify an alternative package.
For now I was handling only with package overrides but it's not very user friendly, a wrapper would be nice, https://github.com/DeltaEvo/nixos-configs/blob/master/machines/oracle.nix#50
