From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinegrow: bugfix for missing gsettings
Date: Fri, 01 Apr 2022 07:44:14 +0000
Message-ID: <166275.c1085542479@nixpkgs.nixlore.dev>
In-Reply-To: <166275@nixpkgs.nixlore.dev>
References: <166275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166275#issuecomment-1085542479
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Artturin 
thanks for having a look!
Unfortunatly, your changes fail when trying to open a file:
`No GSettings schemas are installed on the system`

This is why I switched from `wrapGApps`. 

Maybe you have another idea?
