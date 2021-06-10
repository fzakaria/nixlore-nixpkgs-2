From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can Systemd 247 "credentials" logic solve secret management for us?
Date: Thu, 10 Jun 2021 15:09:03 +0000
Message-ID: <102397.c858705235@nixpkgs.nixlore.dev>
In-Reply-To: <102397@nixpkgs.nixlore.dev>
References: <102397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102397#issuecomment-858705235
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's carry the discussion over to https://github.com/systemd/systemd/issues/19604#issuecomment-858703583 - that's unrelated to whether systemd 247's credential logic can be used to solve secret management.

It can, as demonstrated in https://github.com/NixOS/nixpkgs/issues/102397#issuecomment-858574881, it just requires some wrapper scripts for services not supporting reading secrets from files, and assembling these files with environment variables passed at runtime - so closing this issue.
