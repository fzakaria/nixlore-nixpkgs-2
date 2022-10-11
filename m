From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mediathekview: 13.8.0 -> 13.9.1
Date: Tue, 11 Oct 2022 12:54:21 +0000
Message-ID: <194125.c1274644301@nixpkgs.nixlore.dev>
In-Reply-To: <194125@nixpkgs.nixlore.dev>
References: <194125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194125#issuecomment-1274644301
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As it is now there is no way to override/add dependencies directly to the environment of the wrapped files.

Yes, mostly because it triggers a rebuild and adding it to your entire environment is easier. The rebuild could be circumvented by using an extra package for wrapping like firefox or chromium.

> Is there something that would create problems to use buildInputs for wrapped scripts?

It won't nicely work with cross compiling. 

---

Why do you want to add extra packages to the wrapper? Why not add it to your entire environment?
