From: "woojiq" <woojiq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `keyd` only remaps laptop keyboard
Date: Sun, 16 Apr 2023 06:17:54 +0000
Message-ID: <226346.c1510103907@nixpkgs.nixlore.dev>
In-Reply-To: <226346@nixpkgs.nixlore.dev>
References: <226346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226346#issuecomment-1510103907
X-GitHub-Login: woojiq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @kylechui, I'm the developer of this service. Tbh, it's really experimental :) When I was writing and testing it also worked with external keyboards if I remember correctly. But now I plugged in a USB keyboard and it doesn't work. I will try to investigate this issue and report back. I also noticed some strange behavior that I haven't resolved yet but want to note: sometimes if you do `nixos-rebuild`, your keyboard stops working completely except some fn keys, I was able to resolve this by restarting my laptop. Really strange problem. I'm glad `keyd` isn't that popular so my crooked hands won't affect many people :cry:
