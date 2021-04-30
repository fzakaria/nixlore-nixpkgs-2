From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcscd's nixos module by default returns policykit auth errors
Date: Fri, 30 Apr 2021 08:18:36 +0000
Message-ID: <121121.c829928160@nixpkgs.nixlore.dev>
In-Reply-To: <121121@nixpkgs.nixlore.dev>
References: <121121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121121#issuecomment-829928160
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(If you're fighting pinentry and you've been messing with gpg-agent make sure you kill gpg-agent and restart it via `systemctl --user`, otherwise gpg starts it itself, often not very correctly.)
