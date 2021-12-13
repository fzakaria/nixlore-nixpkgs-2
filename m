From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/kubernetes: drop tty and stdin for execs in test pods
Date: Mon, 13 Dec 2021 22:14:50 +0000
Message-ID: <150545.c992959019@nixpkgs.nixlore.dev>
In-Reply-To: <150545@nixpkgs.nixlore.dev>
References: <150545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150545#issuecomment-992959019
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disabled the rbac tests as each test was a 10 hour timeout for each hydra eval. 91c6a97243711446471fc8a576cb9d21f516641f needs to be reverted here, I can do it in a few hours.
