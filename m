From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows: add build action
Date: Tue, 04 Aug 2020 19:16:28 +0000
Message-ID: <94658.c668776695@nixpkgs.nixlore.dev>
In-Reply-To: <94658@nixpkgs.nixlore.dev>
References: <94658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94658#issuecomment-668776695
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It's to migrate responsibilities from ofborg.
> 
> Do you mean that this is intended to replace ofborg?

Ideally yes. It's less maintenance effort in long term if we offload the github api integration to github itself. There have been some problems with webhooks in the past if I remember correctly. Also the current UI for logs is not as good as having the log output directly in github itself. But I also would like to hear @grahamc opinion on that.

> 
> > The idea is to combined this with a binary cache
> 
> Who has write access to this binary cache?

The Github CI and repo admins. The signing key would be stored in github itself. @domenkozar offered to host it. In any case it would be kept separate from hydra.
