From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: omnisharp-roslyn fails to build
Date: Fri, 28 Oct 2022 07:06:35 +0000
Message-ID: <197894.c1294553226@nixpkgs.nixlore.dev>
In-Reply-To: <197894@nixpkgs.nixlore.dev>
References: <197894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/197894#issuecomment-1294553226
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did you run `nix-channel` as root?  You can have user channels with the same name as the ones on the root account which can be quite confusing.  Maybe try `sudo nix-channel --update`?
