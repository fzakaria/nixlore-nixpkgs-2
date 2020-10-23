From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ftputil: fix tests on darwin
Date: Fri, 23 Oct 2020 01:31:48 +0000
Message-ID: <101263.c714851208@nixpkgs.nixlore.dev>
In-Reply-To: <101263@nixpkgs.nixlore.dev>
References: <101263@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101263#issuecomment-714851208
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They're already testing two other variants. Please ask upstream if they can add

> nodename nor servname provided, or not known

to this test and disable this test conditionally dependent on `stdenv.isDarwin` with a comment referencing the upstream issue.
