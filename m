From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] pkgs.dockertools.buildLayeredImage: customisable layering strategy
Date: Sat, 30 Nov 2024 03:38:36 +0000
Message-ID: <122608.r2470702401@nixpkgs.nixlore.dev>
In-Reply-To: <122608@nixpkgs.nixlore.dev>
References: <122608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122608#pullrequestreview-2470702401
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Merging this as a refactor of the underlying algorithm and reviewed by @roberth and myself. The DSL is still an internal representation. Still needs good documentation, helper wrappers, and perhaps some design iteration.

I am also looking at the maintainability.  If this turns out to be too expensive we should consider reverting.

Reviewed-by: tomberek <tomberek@users.noreply.github.com>
