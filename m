From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] steam: fix missing gsettings-schemas dependency
Date: Tue, 09 May 2023 05:37:34 +0000
Message-ID: <230375.c1539439245@nixpkgs.nixlore.dev>
In-Reply-To: <230375@nixpkgs.nixlore.dev>
References: <230375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230375#issuecomment-1539439245
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The dedup check @lelgenio added should mean it's fine to wait and remove the xdg reference in unityhub as a subsequent pr. (let this one merge without an additional cycle :D)
