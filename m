From: "ldesgoui" <ldesgoui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: linkerd-unstable contains no binary
Date: Mon, 15 Feb 2021 20:07:06 +0000
Message-ID: <113218.c779426243@nixpkgs.nixlore.dev>
In-Reply-To: <113218@nixpkgs.nixlore.dev>
References: <113218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113218#issuecomment-779426243
X-GitHub-Login: ldesgoui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the bare description, wrote that on my phone.

It seems that `subPackages = [ "cli/cmd" ];` should be replaced with `subPackages = [ "cli" ];`, maybe they've moved where the `main.go` resides a while ago.

When trying that myself, the binary produced is called `cli` and does nothing except print `open github.com/linkerd/linkerd2/charts/linkerd2/values.yaml: no such file or directory` and return error code 1.
