From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ProtonVPN official GUI client
Date: Fri, 26 Nov 2021 19:05:20 +0000
Message-ID: <140367.c980311093@nixpkgs.nixlore.dev>
In-Reply-To: <140367@nixpkgs.nixlore.dev>
References: <140367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140367#issuecomment-980311093
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doesn't seem to work for me. I get an error telling me that my shell value in /etc/shells couldn't be found. Although it is set to fish.

Looks like the same issue from #128114. Honestly, if this is happening on both previous and new versions, then it looks like an issue from the application, not the package.

> I know get another error telling me that an "Unknown error has occurred. If the issue persists, please contact support.". It's a little red banner sliding down on the login window.

Can you please get the logs for this?
