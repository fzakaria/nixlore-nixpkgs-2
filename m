From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vlc: add skin support
Date: Sun, 17 Jan 2021 12:38:44 +0000
Message-ID: <109235.c761805730@nixpkgs.nixlore.dev>
In-Reply-To: <109235@nixpkgs.nixlore.dev>
References: <109235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109235#issuecomment-761805730
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think now libvlc is fine xD

When you asked to fix I didn't understand how to fix the problem then, before sleep, I realized that the problem is skins2 enabled in libvlc, that doesn't make sense, then I set skins2 default parameter to false if libvlc is being built.

This is the first PR that I sent that I was scared because I broke something and I didn't know how to fix it but this kind of problem usually has the solution right before sleep xD. It was an honor question, I must find this solution.

This is one of the things that makes programming awesome.
