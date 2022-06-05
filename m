From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nscd: start in early boot
Date: Sun, 05 Jun 2022 14:09:06 +0000
Message-ID: <154928.c1146811868@nixpkgs.nixlore.dev>
In-Reply-To: <154928@nixpkgs.nixlore.dev>
References: <154928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154928#issuecomment-1146811868
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Still not a fan at all. Adding yet another special case to stc that could also be implemented by native systemd functionality. #154620 would immensely improve the current situation, combined with `stopIfChanged` there almost no issues.
> 
> A fix that would involve only systemd logic would be to add the `After=`s in the systemd builder when `DynamicUser` is set. This way there is no additional NixOS-specific tinkering in a language most people dislike.
> 
> But do what you think is best.

this is what I proposed in https://github.com/NixOS/nixpkgs/pull/105354, but it was rejected.
