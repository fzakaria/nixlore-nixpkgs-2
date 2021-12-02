From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/specialisation: Rephrase in terms of extendModules, noUserModules
Date: Thu, 02 Dec 2021 18:34:35 +0000
Message-ID: <144094.c984891905@nixpkgs.nixlore.dev>
In-Reply-To: <144094@nixpkgs.nixlore.dev>
References: <144094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144094#issuecomment-984891905
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@TransLunarInjection The supposedly legacy `args` flags was still used and was not passed along correctly. #148315 fixes this at the module system level, at the NixOS level and in the documentation module.
