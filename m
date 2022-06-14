From: "rski" <rski@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gopls fails due to `GOPROXY=off`
Date: Tue, 14 Jun 2022 21:15:02 +0000
Message-ID: <177632.c1155719588@nixpkgs.nixlore.dev>
In-Reply-To: <177632@nixpkgs.nixlore.dev>
References: <177632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177632#issuecomment-1155719588
X-GitHub-Login: rski
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there is also https://github.com/golang/go/issues/53313 upstream. At this point I think it's very unlikely it is a nix specific issue. Perhaps it is some interaction with the text editor lsp plugin that is causing this. The go repo has instructions on how to debug this https://github.com/golang/tools/blob/master/gopls/doc/troubleshooting.md#capture-logs
