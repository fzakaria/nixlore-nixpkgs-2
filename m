From: "nevivurn" <nevivurn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/plausible: add invite only registrations
Date: Fri, 13 Oct 2023 14:07:30 +0000
Message-ID: <260877.c1761584105@nixpkgs.nixlore.dev>
In-Reply-To: <260877@nixpkgs.nixlore.dev>
References: <260877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260877#issuecomment-1761584105
X-GitHub-Login: nevivurn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If `"invite_only"` is the only allowed non-boolean value, its type could be `either bool (enum [ "invite_only" ])`, right?
