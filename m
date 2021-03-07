From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users: require one of users.users.name.{isSystemUser,isNormalUser}
Date: Sun, 07 Mar 2021 14:43:50 +0000
Message-ID: <115332.c792290121@nixpkgs.nixlore.dev>
In-Reply-To: <115332@nixpkgs.nixlore.dev>
References: <115332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115332#issuecomment-792290121
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting. Maybe you should open a tracking issue and we can tackle this in a follow up PR ? Another possible follow up is requiring to set a group (the current default is `nogroup` and it's not good).
