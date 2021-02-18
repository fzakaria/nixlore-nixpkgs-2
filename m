From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytestCheckHook: add support for disabling arbitrary paths
Date: Thu, 18 Feb 2021 13:28:48 +0000
Message-ID: <113167.c781343598@nixpkgs.nixlore.dev>
In-Reply-To: <113167@nixpkgs.nixlore.dev>
References: <113167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113167#issuecomment-781343598
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While #113220 is working to enable paths, that include whitespaces, this change allows to use multiple paths that can be either directory or file. I think we should merge this now, and rebase #113220 on top of it, so we don't get more disabledTestFiles in the meantime.
