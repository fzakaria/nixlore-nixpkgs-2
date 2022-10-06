From: "addict3d" <addict3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VMware guest additions support for aarch64
Date: Thu, 06 Oct 2022 03:06:41 +0000
Message-ID: <147650.c1269245205@nixpkgs.nixlore.dev>
In-Reply-To: <147650@nixpkgs.nixlore.dev>
References: <147650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147650#issuecomment-1269245205
X-GitHub-Login: addict3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you tell me how to single pick this PR in my configuration?

Yes. There are multiple ways to do this. So finding the simplest or easiest way will depend on your current setup.

How do you define/import nixpkgs in your configuration?

> Define an override?

That'd be one way to do it. AFAIK you'd need to add the vmware-guest.nix file to `disabledModules` ([see "66.7. Replace Modules"](https://nixos.org/manual/nixos/stable/index.html#sec-replace-modules)), and bind a new nixpkgs reference to my branch, where you'd import that module from.
