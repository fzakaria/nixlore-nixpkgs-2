From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/httpd: respect hostName when provisioning certificates
Date: Thu, 03 Sep 2020 12:56:02 +0000
Message-ID: <96923.c686470051@nixpkgs.nixlore.dev>
In-Reply-To: <96923@nixpkgs.nixlore.dev>
References: <96923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96923#issuecomment-686470051
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's up to you people - the change in https://github.com/NixOS/nixpkgs/pull/91121/files#diff-67cf2394795df903410ca0d6de1fa388R658 is a little bit different but I don't know what's the actual difference. I just don't want to prevent getting #91121 merged quickly. But it seems like it may not make it into 20.09 so getting this in may be benefical.

I looked at this a day ago and I think the only difference is that I used builtins.map instead of mapAttrs', as to match the nginx code. The functionality is the same.
