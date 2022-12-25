From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vimPlugins.copilot-lua: init at 2022-12-20
Date: Sun, 25 Dec 2022 23:50:10 +0000
Message-ID: <207709.c1364755712@nixpkgs.nixlore.dev>
In-Reply-To: <207709@nixpkgs.nixlore.dev>
References: <207709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207709#issuecomment-1364755712
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> and ditch the 2 update ones 

I think it's never a bad thing to keep things up to date

> doesn't it need curl or some tool to communicate with the api

it only optionally depends on curl for `copilot.auth.get_cred` iiuc
it does depend on node, but it can be overridden with `copilot_node_command` and there are also multiple versions of node (and node installers) in nixpkgs, so I don't think we should patch the node commands
