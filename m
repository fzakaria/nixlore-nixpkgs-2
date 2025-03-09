From: "AlexeiKharchev" <AlexeiKharchev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: symlinkJoin: Override directory Variables
Date: Sun, 09 Mar 2025 10:32:06 +0000
Message-ID: <248177.c2708787290@nixpkgs.nixlore.dev>
In-Reply-To: <248177@nixpkgs.nixlore.dev>
References: <248177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248177#issuecomment-2708787290
X-GitHub-Login: AlexeiKharchev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also you can make shared file (or even symlink to common config file) as standalone derivation.
After that you can define this file inside another packages
