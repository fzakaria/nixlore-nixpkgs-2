From: "pietdevries94" <pietdevries94@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] playwright: 1.34.3 > 1.37.0
Date: Wed, 16 Aug 2023 07:05:14 +0000
Message-ID: <246551.c1680074683@nixpkgs.nixlore.dev>
In-Reply-To: <246551@nixpkgs.nixlore.dev>
References: <246551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246551#issuecomment-1680074683
X-GitHub-Login: pietdevries94
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for your contribution! The change looks good to me.
> 
> To prevent future inconsistencies, would you please add `passthru.updateScript = . /update.sh;` to the python module?

I have added the line to the the other passthru stuff
Also, version 1.37.0 is out, so I updated it that step further.
The update script missed a jq import, which the script used, so I also added that
