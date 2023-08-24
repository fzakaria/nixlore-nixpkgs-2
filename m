From: "NotAShelf" <NotAShelf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] waybar: enable experimental features
Date: Thu, 24 Aug 2023 13:19:58 +0000
Message-ID: <251115.c1691663121@nixpkgs.nixlore.dev>
In-Reply-To: <251115@nixpkgs.nixlore.dev>
References: <251115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251115#issuecomment-1691663121
X-GitHub-Login: NotAShelf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I have no preference about this here. I am just thinking about the combinatorial explosion.
> 
> Why the upstream call that "experimental" to begin with? If such experimental functionality is not api-unstable and not dangerous (on the sense of "too sensitive code, expect buffer overflows"), then I believe there is nothing bad in enabling it by default.

I think it is because it tries to call for wayland protocols that are not yet merged, but are expected to be implemented by the compositor. But I can assure you that running "experimental" Waybar has caused no problems over the past year or so, during which I've used Waybar on both Archlinux and NixOS.
