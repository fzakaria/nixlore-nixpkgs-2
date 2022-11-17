From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/environment: accept path for variables and sessionVariables
Date: Thu, 17 Nov 2022 01:07:02 +0000
Message-ID: <201427.c1317908117@nixpkgs.nixlore.dev>
In-Reply-To: <201427@nixpkgs.nixlore.dev>
References: <201427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201427#issuecomment-1317908117
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

so we can do things like `RIPGREP_CONFIG_PATH = writeText blahblah;` instead of `RIPGREP_CONFIG_PATH = "${writeText blahblah};`
