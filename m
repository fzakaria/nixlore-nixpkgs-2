From: "techknowlogick" <techknowlogick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: init at 1.22.0
Date: Wed, 27 Jul 2022 16:00:10 +0000
Message-ID: <171577.c1196949145@nixpkgs.nixlore.dev>
In-Reply-To: <171577@nixpkgs.nixlore.dev>
References: <171577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171577#issuecomment-1196949145
X-GitHub-Login: techknowlogick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yrd @ckiee thank you both for reviewing this PR. As @ckiee has said in one of my other PRs, I should really be testing with NixOS, as using darwin lots of system libraries already exist that I am relying on. However, even with playwright distributing browsers itself, there are system libraries that are still needed when using NixOS.

This PR needs more work (the FHS stuff especially that @ckiee mentioned above, and determining which specific system libs are needed), however I'm not able to commit the time needed for this specific PR as I'm not using playwright anymore.

I'm going to close this PR now, but if anyone else would like to continue it I would be happy for you to use any piece of this existing PR if it can help it any way.
