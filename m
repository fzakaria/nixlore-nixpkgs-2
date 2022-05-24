From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nuweb: add -fcommon workaround
Date: Tue, 24 May 2022 02:38:35 +0000
Message-ID: <174020.c1135335556@nixpkgs.nixlore.dev>
In-Reply-To: <174020@nixpkgs.nixlore.dev>
References: <174020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174020#issuecomment-1135335556
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there any reason you can't do all of those -fcommon workarounds in one single PR

That will make the PR hard to review (e.g. the diff is large and the GitHub UI does not really do good job for this case), test (e.g. we need to ensure the workaround is really required and mass rebuilds make it hard to do so) and maintain (e.g. merge conflicts can always happen).
