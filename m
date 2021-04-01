From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs-15_x: 15.12.0 -> 15.13.0
Date: Thu, 01 Apr 2021 17:15:06 +0000
Message-ID: <118250.c812051191@nixpkgs.nixlore.dev>
In-Reply-To: <118250@nixpkgs.nixlore.dev>
References: <118250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118250#issuecomment-812051191
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam do you think we could split dev and lib?

nodejs-15_x: Ask if output path include (2.3M) could be split with outputs = [ ... "dev" ];                                                                                   nodejs-15_x: Ask if output path lib (13.9M) could be split with outputs = [ ... "lib" ];
