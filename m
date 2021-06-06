From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bind: add extraPreStart option
Date: Sun, 06 Jun 2021 02:27:15 +0000
Message-ID: <125715.c855326435@nixpkgs.nixlore.dev>
In-Reply-To: <125715@nixpkgs.nixlore.dev>
References: <125715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125715#issuecomment-855326435
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Long ago there used to be something like `types.str` which didn't merge and was replaced by `types.lines` which do merge. So it should work fine. If I recall correctly @roberth even added support that you can mix `serviceConfig.ExecStartPre` and `preStart` together for maximum flexibility.
