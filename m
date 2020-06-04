From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libucl: init at 0.8.1
Date: Thu, 04 Jun 2020 10:09:11 +0000
Message-ID: <89408.c638755011@nixpkgs.nixlore.dev>
In-Reply-To: <89408@nixpkgs.nixlore.dev>
References: <89408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89408#issuecomment-638755011
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The library seems to have afew configure options that are set to `off` be default, maybe you want to look into enabling and adding derivation options for them?

There are
- optional utilities based on the library
- optional functionalities like regex / signature checks and url support as well as
- a version of the library that can be used with Lua.

See [configure.ac](https://github.com/vstakhov/libucl/blob/e6c5d8079b95796099693b0889f07a036f78ad77/configure.ac#L53-L72).
