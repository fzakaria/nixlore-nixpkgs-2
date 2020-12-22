From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] linux_lqx: init at 5.9.15
Date: Tue, 22 Dec 2020 15:26:03 +0000
Message-ID: <107148.c749597397@nixpkgs.nixlore.dev>
In-Reply-To: <107148@nixpkgs.nixlore.dev>
References: <107148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107148#issuecomment-749597397
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry for the inconvenience, I already tried to solve this. I was told that there used to be a bot doing this and it was "temporarily" disabled. 

For reference: https://github.com/NixOS/rfc39/issues/3

> I asked in Discord about how to deal with the membership manually and didn't get any replies. If anyone reading this comment has any suggestions on that please share :)

The bottle-neck for manual membership additions is pretty thin. I think it requires owner permission, which only a handful of people have. I think that is why nobody is doing manual additions of maintainers: It doesn't scale, and if somebody starts to do it they would probably soon receive too many requests. So unfortunately there is not much you can do right now, except wait or contribute to https://github.com/NixOS/rfc39/issues/3.
