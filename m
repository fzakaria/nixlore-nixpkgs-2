From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mosquitto module prohibits some configurations
Date: Sun, 17 Jan 2021 13:25:05 +0000
Message-ID: <107355.c761812386@nixpkgs.nixlore.dev>
In-Reply-To: <107355@nixpkgs.nixlore.dev>
References: <107355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107355#issuecomment-761812386
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using [settings](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md#part-1-structural-settings-instead-of-stringly-extraconfig) like options instead of the various "extra" configuration options that exist in the module might alleviate some of these problems.

As far as breaking changes go, if the changes are truly justified and provide large value (which in this case definitely sounds true), providing detailed release notes on how existing users can successfully upgrade is an acceptable solution (usually).

I would encourage you to work on a PR 👍
