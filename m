From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can Systemd 247 "credentials" logic solve secret management for us?
Date: Thu, 10 Jun 2021 14:36:49 +0000
Message-ID: <102397.c858678062@nixpkgs.nixlore.dev>
In-Reply-To: <102397@nixpkgs.nixlore.dev>
References: <102397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102397#issuecomment-858678062
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda you can't reproduce the command output I posted in my comments ([here](https://github.com/NixOS/nixpkgs/issues/102397#issuecomment-858574881) and [here](https://github.com/systemd/systemd/issues/19604#issuecomment-858606006))?

I think your issue is that in your example you want systemd to do the substitution, not a wrapper script.
