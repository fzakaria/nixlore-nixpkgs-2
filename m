From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {btcpayserver,nbxplorer}: use buildDotnetModule
Date: Tue, 19 Oct 2021 20:29:13 +0000
Message-ID: <142218.c947080767@nixpkgs.nixlore.dev>
In-Reply-To: <142218@nixpkgs.nixlore.dev>
References: <142218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142218#issuecomment-947080767
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without it, everyone packaging gnome applications would manually need to set `makeWrapperArgs+=("''${gappsWrapperArgs[@]")`, or they would have to double-wrap. Either way not great solutions. 
The empty array being there doesn't change anything in non-gnome environments, as it just gets skipped over.

I'm unsure of a better alternative.
