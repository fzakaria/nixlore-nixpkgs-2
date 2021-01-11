From: "neonfuz" <neonfuz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: discord: clicking links does not open them in browser
Date: Mon, 11 Jan 2021 16:31:28 +0000
Message-ID: <108995.c758069726@nixpkgs.nixlore.dev>
In-Reply-To: <108995@nixpkgs.nixlore.dev>
References: <108995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108995#issuecomment-758069726
X-GitHub-Login: neonfuz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay I solved the issue for myself, was user error. I was using discord from nixos-unstable while my OS is on nixos-20.09. I was doing this for packages that updated more frequently than every 6 months not realizing that nixos backports many such updates. I'm still interested in how discord is wrapped, if it used the xdg-open from my path this wouldn't have been an issue in the first place.
