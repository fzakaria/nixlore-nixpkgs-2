From: "jrolfs" <jrolfs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: fix build on darwin
Date: Fri, 31 Mar 2023 17:35:00 +0000
Message-ID: <219412.c1492341820@nixpkgs.nixlore.dev>
In-Reply-To: <219412@nixpkgs.nixlore.dev>
References: <219412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219412#issuecomment-1492341820
X-GitHub-Login: jrolfs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi there, thank you so much for picking up on this so quickly... however I'm still unable to build the latest **atuin** on Darwin, and I'm a little confused as to why that's the case. It seems `xvfb-run.meta.available` is still evaluating to `true` despite the fact that it's definitely not available on `darwin`.

https://user-images.githubusercontent.com/288160/229189398-ef235dc4-645d-4fc6-bd4b-572dcbd3a104.png

I've hard-coded the value for now so this doesn't block me, but any insight here is very much appreciated. Thanks for all your hard work :)
