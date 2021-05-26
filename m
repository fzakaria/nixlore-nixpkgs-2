From: "alarixnia" <alarixnia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bozohttpd: init
Date: Wed, 26 May 2021 18:27:33 +0000
Message-ID: <124210.c849018563@nixpkgs.nixlore.dev>
In-Reply-To: <124210@nixpkgs.nixlore.dev>
References: <124210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124210#issuecomment-849018563
X-GitHub-Login: alarixnia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect some of the `-D` flags we pass are also unnecessary for non-glibc, but they don't hurt either probably.

Are you sure about this patch? libm and libcrypt aren't glibc-exclusive, they're also needed on BSD systems. It would be better to have a portable test somewhere. Or just limit it to non-Darwin for now. @sternenseemann
