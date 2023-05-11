From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Fast nixos test eval
Date: Thu, 11 May 2023 17:54:09 +0000
Message-ID: <230523.c1544439391@nixpkgs.nixlore.dev>
In-Reply-To: <230523@nixpkgs.nixlore.dev>
References: <230523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230523#issuecomment-1544439391
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Individual test are not worth reporting on, but we could announce that this is happening.

> warning / deprecation notice

They're not really a public interface, in the sense that nixpkgs is a library of packages and modules and whatnot, but it is a frequently used user interface nonetheless.

Speaking of policy, this should probably be a formal community decision before we migrate other people's tests. Do you think it should be an RFC?
