From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.power-profiles-daemon: enable polkit
Date: Wed, 19 Apr 2023 14:39:51 +0000
Message-ID: <227065.c1514859892@nixpkgs.nixlore.dev>
In-Reply-To: <227065@nixpkgs.nixlore.dev>
References: <227065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227065#issuecomment-1514859892
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The error in question is indeed authorization-related and originates from the `gdbus call` command. I agree with the conclusion.

> Error: GDBus.Error:org.freedesktop.DBus.Error.AccessDenied: Not Authorized: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name org.freedesktop.PolicyKit1 was not provided by any .service files
