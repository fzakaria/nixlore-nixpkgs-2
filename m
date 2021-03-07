From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users: require one of users.users.name.{isSystemUser,isNormalUser}
Date: Sun, 07 Mar 2021 14:09:53 +0000
Message-ID: <115332.c792285317@nixpkgs.nixlore.dev>
In-Reply-To: <115332@nixpkgs.nixlore.dev>
References: <115332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115332#issuecomment-792285317
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Additionally should we throw a warning (and eventually error) if `createHome = true;` when `isSystemUser = true;` as well?
