From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add mkEnabledOption
Date: Tue, 13 Oct 2020 22:10:42 +0000
Message-ID: <94983.c708036917@nixpkgs.nixlore.dev>
In-Reply-To: <94983@nixpkgs.nixlore.dev>
References: <94983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94983#issuecomment-708036917
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A lighter implementation might be `{ ... }@args: mkEnableOption args // { default = true; }`
