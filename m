From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cod: mark package as not broken on linux
Date: Mon, 26 Jun 2023 09:42:54 +0000
Message-ID: <239841.c1607096579@nixpkgs.nixlore.dev>
In-Reply-To: <239841@nixpkgs.nixlore.dev>
References: <239841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239841#issuecomment-1607096579
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Works fine locally, but ci fails for some reaosn :/

the only check that fails is 

```No channel PR / This PR is is targeting a channel branch (pull_request) ```

its possible because change of target branch was done after push, I would consider that not an issue
