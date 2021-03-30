From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins: removed phony dependencies attribute
Date: Tue, 30 Mar 2021 10:23:31 +0000
Message-ID: <118034.c810105429@nixpkgs.nixlore.dev>
In-Reply-To: <118034@nixpkgs.nixlore.dev>
References: <118034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118034#issuecomment-810105429
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it would be a good idea to leave the input and throw if it is used. That would prevent eval errors and be a better transition for external usages.
