From: "eljojo" <eljojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] roon-server: revamp
Date: Mon, 27 Jul 2020 22:36:08 +0000
Message-ID: <93715.c664672986@nixpkgs.nixlore.dev>
In-Reply-To: <93715@nixpkgs.nixlore.dev>
References: <93715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93715#issuecomment-664672986
X-GitHub-Login: eljojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi everyone, I'm glad that the roon-server package is getting more attention.

I have to admit it makes me feel a bit sad that this PR was merged before mine, I worked really hard on it and was hoping it'd get merged. 

With that being said, would someone be able to explain to me:
- how this goes about solving the zlib issue?
  - I went through the diff but still can't understand how this fixes the issue
  - I am not doubting that this does indeed fix it, I just want to improve my understanding of nix
  - @Ekleog mentioned the patchelf hook but that was already running before?
- any guidance on how to run this on my local NixOS?
  - it seems superior than what I already have running, but I am not sure how to point my local NixOS to the "master branch" version of this roon-server package.

Thanks for your help and doing this work
