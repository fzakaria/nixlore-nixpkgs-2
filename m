From: "turion" <turion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Rabbitmq: add manager plugin option
Date: Fri, 10 Sep 2021 13:30:37 +0000
Message-ID: <136143.c916906387@nixpkgs.nixlore.dev>
In-Reply-To: <136143@nixpkgs.nixlore.dev>
References: <136143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136143#issuecomment-916906387
X-GitHub-Login: turion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you use `mkEnableOption`, you don't need to supply a default, because it is automatically `false`
