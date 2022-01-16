From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome: switch to makeScopeWithSplicing
Date: Sun, 16 Jan 2022 02:14:54 +0000
Message-ID: <154751.c1013795911@nixpkgs.nixlore.dev>
In-Reply-To: <154751@nixpkgs.nixlore.dev>
References: <154751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154751#issuecomment-1013795911
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After the removal of aliases, cross evaluation is failing on throw. While they are outside the scope, they seem to be brought back in by the spliced package sets.
