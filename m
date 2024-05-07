From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/kanidm: add basic provisioning
Date: Tue, 07 May 2024 18:00:55 +0000
Message-ID: <251598.c2099007185@nixpkgs.nixlore.dev>
In-Reply-To: <251598@nixpkgs.nixlore.dev>
References: <251598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251598#issuecomment-2099007185
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated to support kanidm 1.2.0. Beware that the tests can currently not run correctly because the CLI logout command is broken in kanidm 1.2.0 (refer to their bug tracker for more information). I've locally verified that the tests still work when executed manually. This should fix itself by waiting i guess.
