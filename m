From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cod: init at unstable-2020-09-10
Date: Tue, 15 Sep 2020 19:18:34 +0000
Message-ID: <97700.c692924584@nixpkgs.nixlore.dev>
In-Reply-To: <97700@nixpkgs.nixlore.dev>
References: <97700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97700#issuecomment-692924584
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That is coincidence. The go package path should change in the future to allow downloading it via go get.

Didn't know about that, makes sense to keep this then.

One question, Is there any particular reason for not setting `homepage = src.meta.homepage`, it seems like a nicer approach than setting the GitHub url as a string?
