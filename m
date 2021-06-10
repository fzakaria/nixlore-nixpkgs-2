From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] steam/fhsenv: reorder and fix VK_ICD_FILENAMES
Date: Thu, 10 Jun 2021 21:33:03 +0000
Message-ID: <126435.c859089468@nixpkgs.nixlore.dev>
In-Reply-To: <126435@nixpkgs.nixlore.dev>
References: <126435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126435#issuecomment-859089468
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, that's true. Maybe it's possible to conditionally set VK_ICD_FILENAMES depending on the contents of `config.services.xserver.videoDrivers`?
> 
> I'm not sure why VK_ICD_FILENAMES is necessary, but I'm assuming it's for the pressure-vessel fixes, in which case I don't want to mess with it too much.

Yes, that's what I was thinking, and just start from most specific to least specific. Just reording the items may cause issues for other users. I'll try to cook something up after work

cc @nh2
