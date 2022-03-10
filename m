From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plantuml-server 1.2021.12 -> 1.2022.2
Date: Thu, 10 Mar 2022 17:44:31 +0000
Message-ID: <163431.r906216477@nixpkgs.nixlore.dev>
In-Reply-To: <163431@nixpkgs.nixlore.dev>
References: <163431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163431#pullrequestreview-906216477
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

There are three stable versions of Jetty: 9.4, 10, and 11.
Since there are no other packages in Nixpkgs which use Jetty, I'm OK with upgrading the Jetty package to version 11.

If other packages arise in the future needing version 9.4 or 10, I'll deal with it then.

Reviewed-by: emmanuelrosa <emmanuelrosa@users.noreply.github.com>
