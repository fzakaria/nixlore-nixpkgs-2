From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/peertube: init service
Date: Sun, 30 May 2021 14:04:48 +0000
Message-ID: <119110.c851005715@nixpkgs.nixlore.dev>
In-Reply-To: <119110@nixpkgs.nixlore.dev>
References: <119110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119110#issuecomment-851005715
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin 
I would still like to discuss moving more options into settings: https://github.com/mohe2015/nixpkgs/commit/75a51b422878e2f81ab4658ce970929c522a2b13
I think this prevents you from accidentially overriding settings e.g if you set both `services.peertube.settings.listen.port` and `services.peertube.listenHttp` but set them to different values one of the values is silently lost.

Other than that I would test this a bit after we've discussed this and then I would likely approve it if I don't find any bugs.
I can't merge this though as I don't have the permissions.
