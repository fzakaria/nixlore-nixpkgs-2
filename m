From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `keyd` only remaps laptop keyboard
Date: Sun, 16 Apr 2023 11:30:26 +0000
Message-ID: <226346.c1510307081@nixpkgs.nixlore.dev>
In-Reply-To: <226346@nixpkgs.nixlore.dev>
References: <226346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226346#issuecomment-1510307081
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ybnesm could be that this is another problem with `DeviceAllow`. if removing that doesn't fix the problem we'll probably have to drop DynamicUser and run as a fixed user with sufficient group permissions (or root, if all else fails)
