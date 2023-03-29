From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] k3s_1_23: remove; k3s_1_24: remove; k3s_1_25: remove
Date: Wed, 29 Mar 2023 18:07:37 +0000
Message-ID: <222604.c1489070298@nixpkgs.nixlore.dev>
In-Reply-To: <222604@nixpkgs.nixlore.dev>
References: <222604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222604#issuecomment-1489070298
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Ideally we wouldn't have releases that go EOL during the upcoming 23.05 release either.
> 
> I don't know if I understand correctly. No version is going EOL before 23.05 but version 1.23 of K3s. Stable is not affected by changes here. Assuming removal changes aren't ported to stable.

Yes because we wouldn't want to remove k3s versions it would be nice not to have them in the release in the first place. This way users can be sure they don't end up running an unsupported version at the end of the nixos release. So the question is not if they go end of life before but after the release and before the next one.
