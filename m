From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/fastnetmon-advanced: init
Date: Thu, 28 Sep 2023 09:39:01 +0000
Message-ID: <231065.c1738816722@nixpkgs.nixlore.dev>
In-Reply-To: <231065@nixpkgs.nixlore.dev>
References: <231065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231065#issuecomment-1738816722
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@noisersup I tried to integrate the sqlite backend into this PR, but I don't see a way to use sqlite backend with fastnetmon advanced because fastnetmon advanced has no (documented) option to disable authentication, while the sqlite backend does not support authentication.
