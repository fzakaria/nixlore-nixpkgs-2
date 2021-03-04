From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/libvirtd: adds support for swtpm
Date: Thu, 04 Mar 2021 07:16:10 +0000
Message-ID: <114057.c790380359@nixpkgs.nixlore.dev>
In-Reply-To: <114057@nixpkgs.nixlore.dev>
References: <114057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114057#issuecomment-790380359
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wouldn't it be *much* easier to have `swtpm` look in a predefined global location (such as `/etc`) if it doesn't already do, and then use the module to write the configuration in there? You wouldn't have to do all the wrappers then.
