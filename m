From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picom: 9 -> 9.1
Date: Wed, 16 Feb 2022 14:06:02 +0000
Message-ID: <159934.c1041526171@nixpkgs.nixlore.dev>
In-Reply-To: <159934@nixpkgs.nixlore.dev>
References: <159934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159934#issuecomment-1041526171
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lourkeur do you know if we should keep picom-unstable?
> 
> I guess we can see if picom keeps it's pace with frequent releases after changes and after a couple more releases maybe we drop it?

Yeah, this was my idea when we introduced `picom-unstable`. Once `picom` releases were being done more frequently we could simply alias `picom-unstable = picom`.
