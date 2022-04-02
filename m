From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ensure that `torchvision` uses the same `cudatoolkit` version as `pytorch`
Date: Sat, 02 Apr 2022 22:21:37 +0000
Message-ID: <166948.c1086734061@nixpkgs.nixlore.dev>
In-Reply-To: <166948@nixpkgs.nixlore.dev>
References: <166948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166948#issuecomment-1086734061
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Add cudatoolkit to the passthru of pytorch and then add asserts to the torchvision derivation.

Agreed, we should definitely start with this before we attempt [any smart solutions](https://github.com/NixOS/nixpkgs/issues/163704#issuecomment-1083454974)
