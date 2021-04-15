From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/moodle-dl: init module
Date: Thu, 15 Apr 2021 00:16:44 +0000
Message-ID: <118192.r636175727@nixpkgs.nixlore.dev>
In-Reply-To: <118192@nixpkgs.nixlore.dev>
References: <118192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118192#pullrequestreview-636175727
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry I was just reading through https://pypi.org/project/moodle-dl/ and the documentation implies that `moodle-dl` may try to write to the `config.json` file. This would be a problem.

Can you please comment on this?
