From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/charybdis: implement reload functionality
Date: Wed, 01 Dec 2021 12:02:06 +0000
Message-ID: <148082.c983572977@nixpkgs.nixlore.dev>
In-Reply-To: <148082@nixpkgs.nixlore.dev>
References: <148082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148082#issuecomment-983572977
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> we might want to consider updating the description in reloadIfChanged to mention security considerations

Not sure what security considerations you have in mind, given that both the symlink and the file it links to are root owned anyway.
