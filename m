From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lite-xl: init at 2.0.1
Date: Mon, 30 Aug 2021 11:01:08 +0000
Message-ID: <136095.c908246974@nixpkgs.nixlore.dev>
In-Reply-To: <136095@nixpkgs.nixlore.dev>
References: <136095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136095#issuecomment-908246974
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> force-push (amend) :: apply Darwin fix

Please split the changes required to get `agg` building into a separate commit before `lite-xl`, i.e. `agg: enable build on darwin`.
