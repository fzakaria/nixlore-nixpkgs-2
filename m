From: "Jackaed" <Jackaed@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel Lockdown is not enabled
Date: Thu, 08 Feb 2024 17:44:23 +0000
Message-ID: <251159.c1934636238@nixpkgs.nixlore.dev>
In-Reply-To: <251159@nixpkgs.nixlore.dev>
References: <251159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251159#issuecomment-1934636238
X-GitHub-Login: Jackaed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think it's bad to have it disabled by default, but I don't see the harm in having an option to enable it without having to recompile the kernel locally. The question of whether it's possible to have a kernel with lockdown on nixos isn't really a question, you can already do it with the above patch. The only question is whether doing so forces you to locally recompile the kernel. I understand the issue it has with reproducibility.
