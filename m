From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ldaptor: run tests
Date: Thu, 21 Jan 2021 09:55:57 +0000
Message-ID: <110151.c764518473@nixpkgs.nixlore.dev>
In-Reply-To: <110151@nixpkgs.nixlore.dev>
References: <110151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110151#issuecomment-764518473
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This breaks the ldap-proxy part of the privacyidea module, so I'm going to (partially) revert it and run the tests only on py3k.

But ldaptor does not support Python 2: https://github.com/twisted/ldaptor/blob/v20.1.1/setup.cfg#L22
