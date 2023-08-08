From: "pyrox0" <pyrox0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitea: using remote postgres server does not work
Date: Tue, 08 Aug 2023 20:43:11 +0000
Message-ID: <248009.c1670281499@nixpkgs.nixlore.dev>
In-Reply-To: <248009@nixpkgs.nixlore.dev>
References: <248009@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248009#issuecomment-1670281499
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You have not disabled creating a local database instance, which can be done by setting `services.gitea.database.createDatabase` to `false`. Please add this to your configuration and retry!
