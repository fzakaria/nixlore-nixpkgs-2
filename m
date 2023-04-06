From: "tarunKoyalwar" <tarunKoyalwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alterx: init at 0.0.1
Date: Thu, 06 Apr 2023 10:46:37 +0000
Message-ID: <224645.c1498868273@nixpkgs.nixlore.dev>
In-Reply-To: <224645@nixpkgs.nixlore.dev>
References: <224645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224645#issuecomment-1498868273
X-GitHub-Login: tarunKoyalwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@IndeedNotJames , update flags in all tools of @projectdiscovery tools . tries to update binary itself . depending on how and where it is installed it needs sudo permissions.

Ex: installed using `go` => no need for sudo since $HOME/.go/bin is writable
      installed using pkg manager ex: apt => sudo is needed since /usr/bin is not writable to normal users
I think this is also case here ^
