From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS + Steam discussion thread
Date: Tue, 19 Apr 2022 06:13:54 +0000
Message-ID: <108598.c1102132530@nixpkgs.nixlore.dev>
In-Reply-To: <108598@nixpkgs.nixlore.dev>
References: <108598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108598#issuecomment-1102132530
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't really expect valve and 3rd parties to adopt nix, as nix still doesn't have amazing first class windows support.

Valve has provided documentation in how they expect proton and pressure-vessel to be communicated to with dependencies, and I think that's enough short term.

Obviously I'm hopeful that nix will eventually solve a lot of hard problems and would love for upstreams such as lutris or steam to adopt some or all nix into their workflows. Until then, we can just provide a pseudo FHS environment for it to thrive.
