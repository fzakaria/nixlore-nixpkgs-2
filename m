From: "justinlovinger" <justinlovinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: On the NixOS desktop install a default browser?
Date: Tue, 27 Oct 2020 19:16:39 +0000
Message-ID: <101729.c717477397@nixpkgs.nixlore.dev>
In-Reply-To: <101729@nixpkgs.nixlore.dev>
References: <101729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101729#issuecomment-717477397
X-GitHub-Login: justinlovinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it would be interesting if putting a package like evince into systemPackages would instead turn on a nixos option instead of just putting it into system path only, thusly avoiding mis-configuration if a nixos module needs to exist for a specific program

Perhaps warn the user if a package in `systemPackages` has a corresponding `programs.` option.
