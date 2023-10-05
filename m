From: "ctheune" <ctheune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: trace: warning: mdadm: Neither MAILADDR nor PROGRAM has been set. This will cause the `mdmon` service to crash.
Date: Thu, 05 Oct 2023 03:27:56 +0000
Message-ID: <254807.c1747978780@nixpkgs.nixlore.dev>
In-Reply-To: <254807@nixpkgs.nixlore.dev>
References: <254807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/254807#issuecomment-1747978780
X-GitHub-Login: ctheune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We did change the situation so that systems that rely on implicit configuration from older stateVersions will not generate the warning any longer.
