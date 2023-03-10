From: "feathecutie" <feathecutie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu: suddenly no image output
Date: Fri, 10 Mar 2023 00:23:14 +0000
Message-ID: <176915.c1463028321@nixpkgs.nixlore.dev>
In-Reply-To: <176915@nixpkgs.nixlore.dev>
References: <176915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176915#issuecomment-1463028321
X-GitHub-Login: feathecutie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Same issue here on kernel 6.2.1 using an integrated Ryzen 5700U on an HP Envy x360.
The bug doesn't seem to be NixOS specific and I found at least [this](https://bugzilla.kernel.org/show_bug.cgi?id=213713) and [this](https://bugzilla.kernel.org/show_bug.cgi?id=214829) issue in the kernel bug tracker describing the same thing, but I have no idea if there's a fix yet.
