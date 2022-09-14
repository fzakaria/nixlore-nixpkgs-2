From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cypress: 10.3.1 -> 10.8.0
Date: Wed, 14 Sep 2022 16:13:42 +0000
Message-ID: <191199.c1246999315@nixpkgs.nixlore.dev>
In-Reply-To: <191199@nixpkgs.nixlore.dev>
References: <191199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191199#issuecomment-1246999315
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`Cypress` is named in uppercase. Which causes `nix run`to fail:

![image](https://user-images.githubusercontent.com/5861043/190207377-d137e814-c583-406a-93e2-2efefb3c7311.png)

On dynamic linking to lowercase, I expect it to work (without requiring `meta.mainProgram`).
