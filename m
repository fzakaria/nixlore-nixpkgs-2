From: "ic4-y" <ic4-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: helmfile does not recognize helm plugins
Date: Thu, 10 Aug 2023 10:28:00 +0000
Message-ID: <217768.c1672964542@nixpkgs.nixlore.dev>
In-Reply-To: <217768@nixpkgs.nixlore.dev>
References: <217768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217768#issuecomment-1672964542
X-GitHub-Login: ic4-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yurrriq Thank you for the fast reply! You were indeed correct, even though I had updated my flake, my nixpkgs in the unstable channel were not up-to-date enough it seems. They now are.

Both your solutions work fine now. Running `helmfile init` picks up the plugins now, just complaining about `helm-git` being too outdated. But that is for another issue.

I have a feeling though I should translate my gratitude into creating a piece of documentation on nixos wiki for this. Afaik there is no documentation as of now on how to get up and running with `helm` and `helmfile` quickly. I will write that up in the coming days I think.
