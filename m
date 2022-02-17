From: "hexagonal-sun" <hexagonal-sun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] volk: fix build for apple silicon
Date: Thu, 17 Feb 2022 07:58:12 +0000
Message-ID: <160152.c1042668087@nixpkgs.nixlore.dev>
In-Reply-To: <160152@nixpkgs.nixlore.dev>
References: <160152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160152#issuecomment-1042668087
X-GitHub-Login: hexagonal-sun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar Ah, sorry this got merged.  Feel free to revert. Yes, I think we may as well target this at `2.5.1` as we'll have more options. It looks like `cpu_features` isn't packaged in nixpkgs, I think it makes sense to package that up and make `volk` use that.  What are your thoughts?
