From: "jjettenCamunda" <jjettenCamunda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zbctl: init at 8.0.6
Date: Fri, 16 Sep 2022 07:35:40 +0000
Message-ID: <190114.c1249024178@nixpkgs.nixlore.dev>
In-Reply-To: <190114@nixpkgs.nixlore.dev>
References: <190114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190114#issuecomment-1249024178
X-GitHub-Login: jjettenCamunda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Do we not need `autoPatchelfHook` on Linux?
> 
> I only tested the linux install inside a container, there was no issue there, I'll try it out tonight on my home Nixos.

Tested it on NixOs as well, the tool just works, no `autoPatchelfHook` needed.
