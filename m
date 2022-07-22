From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] obs-studio-plugins: normalized names and folders
Date: Fri, 22 Jul 2022 12:59:27 +0000
Message-ID: <182401.c1192548185@nixpkgs.nixlore.dev>
In-Reply-To: <182401@nixpkgs.nixlore.dev>
References: <182401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182401#issuecomment-1192548185
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As long as these still show up in `nix search` and search.nixos.org when searching these names as you typically would then thats fine

Through top-level `obs-studio-plugins`, `obs` is already part of name. It lists:

![image](https://user-images.githubusercontent.com/5861043/180443746-a7dbffe8-17c1-4731-9f18-64ff014c2d8c.png)

> We might need to put the original name in the description

I've avoided making changes to keep it as a `git move`.

Still, if the change is really necessary, how should the name be added, for example:

> obs-ndi.meta.description = "Network A/V plugin for OBS Studio";

What should it be instead?
