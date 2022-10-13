From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: btrbk: settings option (in NixOS module) mishandles non-volume sections
Date: Thu, 13 Oct 2022 16:25:48 +0000
Message-ID: <195660.c1277879278@nixpkgs.nixlore.dev>
In-Reply-To: <195660@nixpkgs.nixlore.dev>
References: <195660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195660#issuecomment-1277879278
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixing the sort order would be a good occasion to make it clear in the description of the option.

About making settings typed: @voidless did it https://github.com/NixOS/nixpkgs/pull/118629 but it would be better with a free-form module so that we do not need to adapt the module when new options are added to btrbk like rfc 42 advises. (note that I didn't know about free-form modules when I rejected this PR)
