From: "oxzi" <oxzi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bonzomatic: 2018-03-29 -> 2021-03-07
Date: Tue, 06 Apr 2021 07:27:52 +0000
Message-ID: <118602.c813894064@nixpkgs.nixlore.dev>
In-Reply-To: <118602@nixpkgs.nixlore.dev>
References: <118602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118602#issuecomment-813894064
X-GitHub-Login: oxzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if wrapping the binary is a good idea in this case. End-users expect that if they provide no argument, the configuration file from the working directory gets read […]. The proposed changes would change this behavior.

You are absolutely right with your objection. This change was based on the discussion in your previous pull request #39171.

> I think that leaving the config file in the bonzomatic directory of nixpkgs and maybe a comment in `default.nix` is sufficient.

This seems like a good compromise. I have removed the additional wrapper again and also create an exemplary `config.json` file within the package.
